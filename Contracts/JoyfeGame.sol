// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ReentrancyGuard} from "@openzeppelin/contracts/utils/ReentrancyGuard.sol";
import {IERC20} from "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import {SafeERC20} from "@openzeppelin/contracts/token/ERC20/utils/SafeERC20.sol";

interface IJoyfeToken is IERC20 {
    function mint(address to, uint256 amount) external;
}

interface IJoyfeWhitelist {
    function allowPlayer(address player) external;
    function banPlayer(address player) external;
    function isAllowed(address player) external view returns (bool);
    function isBanned(address player) external view returns (bool);
}

contract JoyfeGame is Ownable, ReentrancyGuard {

    using SafeERC20 for IERC20;

    uint256 public constant TOKENS_PER_ETH = 1000;

    uint256 public constant XP_PER_PURCHASE = 25;

    uint256 public constant XP_PER_LEVEL = 100;

    error ZeroAddress();
    error InvalidAmount();
    error InvalidNickname();
    error AlreadyRegistered(address player);
    error NotRegistered(address player);
    error PlayerNotAllowed(address player);
    error PlayerBanned(address player);
    error ItemNotFound(uint256 itemId);
    error ItemNotActive(uint256 itemId);
    error InsufficientStock(uint256 itemId);
    error InvalidItemData();
    error WithdrawalFailed();

    struct Player {
        string nickname;
        uint256 registeredAt;
        uint256 itemsPurchased;
        uint256 level;
        uint256 experience;
    }

    struct Item {
        string name;
        uint256 price;
        uint256 stock;
        bool active;
    }

    IJoyfeToken public immutable joyfeToken;
    IJoyfeWhitelist public immutable joyfeWhitelist;

    uint256 public immutable withdrawalThreshold;

    mapping(address => Player) private players;

    mapping(uint256 => Item) private items;

    mapping(address => mapping(uint256 => uint256))
        private inventory;

    mapping(address => uint256[]) private inventoryItemIds;

    uint256 public nextItemId = 1;

    event PlayerRegistered(
        address indexed player,
        string nickname
    );

    event PlayerAllowed(address indexed player);
    event PlayerBannedEvent(address indexed player);

    event TokensPurchased(
        address indexed player,
        uint256 ethPaid,
        uint256 joyReceived
    );

    event ItemCreated(
        uint256 indexed itemId,
        string name,
        uint256 price,
        uint256 stock
    );

    event ItemStatusChanged(
        uint256 indexed itemId,
        bool active
    );

    event ItemPurchased(
        address indexed player,
        uint256 indexed itemId,
        uint256 quantity
    );

    event ExperienceGained(
        address indexed player,
        uint256 amount
    );

    event LevelIncreased(
        address indexed player,
        uint256 newLevel
    );

    event FundsWithdrawn(
        address indexed recipient,
        uint256 amount
    );

    constructor(
        address tokenAddress,
        address whitelistAddress,
        uint256 threshold
    ) Ownable(msg.sender) {

        if (
            tokenAddress == address(0) ||
            whitelistAddress == address(0)
        ) {
            revert ZeroAddress();
        }

        if (threshold == 0) {
            revert InvalidAmount();
        }

        joyfeToken = IJoyfeToken(tokenAddress);
        joyfeWhitelist = IJoyfeWhitelist(whitelistAddress);
        withdrawalThreshold = threshold;
    }

    modifier onlyRegisteredPlayer() {
        address player = msg.sender;

        if (players[player].registeredAt == 0) {
            revert NotRegistered(player);
        }

        if (joyfeWhitelist.isBanned(player)) {
            revert PlayerBanned(player);
        }

        if (!joyfeWhitelist.isAllowed(player)) {
            revert PlayerNotAllowed(player);
        }

        _;
    }

    function allowPlayer(address player) external onlyOwner {
        joyfeWhitelist.allowPlayer(player);

        emit PlayerAllowed(player);
    }

    function banPlayer(address player) external onlyOwner {
        joyfeWhitelist.banPlayer(player);

        emit PlayerBannedEvent(player);
    }

    function registerPlayer(string calldata nickname) external {

        if (players[msg.sender].registeredAt != 0) {
            revert AlreadyRegistered(msg.sender);
        }

        if (joyfeWhitelist.isBanned(msg.sender)) {
            revert PlayerBanned(msg.sender);
        }

        if (!joyfeWhitelist.isAllowed(msg.sender)) {
            revert PlayerNotAllowed(msg.sender);
        }

        if (
            bytes(nickname).length == 0 ||
            bytes(nickname).length > 24
        ) {
            revert InvalidNickname();
        }

        players[msg.sender] = Player({
            nickname: nickname,
            registeredAt: block.timestamp,
            itemsPurchased: 0,
            level: 1,
            experience: 0
        });

        emit PlayerRegistered(msg.sender, nickname);
    }

    function buyTokens()
        external
        payable
        onlyRegisteredPlayer
        nonReentrant
    {
        if (msg.value == 0) {
            revert InvalidAmount();
        }

        uint256 joyAmount = msg.value * TOKENS_PER_ETH;

        joyfeToken.mint(msg.sender, joyAmount);

        emit TokensPurchased(
            msg.sender,
            msg.value,
            joyAmount
        );

        _withdrawIfThresholdReached();
    }

    receive() external payable nonReentrant {
        _withdrawIfThresholdReached();
    }

    function _withdrawIfThresholdReached() internal {

        uint256 balance = address(this).balance;

        if (balance >= withdrawalThreshold) {

            address recipient = owner();

            (bool success, ) = payable(recipient).call{
                value: balance
            }("");

            if (!success) {
                revert WithdrawalFailed();
            }

            emit FundsWithdrawn(recipient, balance);
        }
    }

    function createItem(
        string calldata name,
        uint256 price,
        uint256 stock
    ) external onlyOwner {

        if (
            bytes(name).length == 0 ||
            price == 0 ||
            stock == 0
        ) {
            revert InvalidItemData();
        }

        uint256 itemId = nextItemId++;

        items[itemId] = Item({
            name: name,
            price: price,
            stock: stock,
            active: true
        });

        emit ItemCreated(itemId, name, price, stock);
    }

    function setItemActive(
        uint256 itemId,
        bool active
    ) external onlyOwner {

        if (bytes(items[itemId].name).length == 0) {
            revert ItemNotFound(itemId);
        }

        items[itemId].active = active;

        emit ItemStatusChanged(itemId, active);
    }

    function buyItem(
        uint256 itemId
    )
        external
        onlyRegisteredPlayer
        nonReentrant
    {
        Item storage item = items[itemId];

        if (bytes(item.name).length == 0) {
            revert ItemNotFound(itemId);
        }

        if (!item.active) {
            revert ItemNotActive(itemId);
        }

        if (item.stock == 0) {
            revert InsufficientStock(itemId);
        }

        uint256 price = item.price;

        item.stock--;

        if (inventory[msg.sender][itemId] == 0) {
            inventoryItemIds[msg.sender].push(itemId);
        }

        inventory[msg.sender][itemId]++;

        players[msg.sender].itemsPurchased++;

        _addExperience(msg.sender, XP_PER_PURCHASE);

        IERC20(address(joyfeToken)).safeTransferFrom(
            msg.sender,
            address(this),
            price
        );

        emit ItemPurchased(msg.sender, itemId, 1);
    }

    function _addExperience(
        address player,
        uint256 amount
    ) internal {

        Player storage playerData = players[player];

        playerData.experience += amount;

        emit ExperienceGained(player, amount);

        while (playerData.experience >= XP_PER_LEVEL) {

            playerData.experience -= XP_PER_LEVEL;
            playerData.level++;

            emit LevelIncreased(
                player,
                playerData.level
            );
        }
    }

    function getPlayer(
        address player
    ) external view returns (Player memory) {
        return players[player];
    }

    function getItem(
        uint256 itemId
    ) external view returns (Item memory) {

        if (bytes(items[itemId].name).length == 0) {
            revert ItemNotFound(itemId);
        }

        return items[itemId];
    }

    function getInventory(
        address player
    )
        external
        view
        returns (
            uint256[] memory itemIds,
            uint256[] memory quantities
        )
    {
        uint256 length = inventoryItemIds[player].length;

        itemIds = new uint256[](length);
        quantities = new uint256[](length);

        for (uint256 i = 0; i < length; i++) {

            uint256 itemId = inventoryItemIds[player][i];

            itemIds[i] = itemId;
            quantities[i] = inventory[player][itemId];
        }
    }
}
