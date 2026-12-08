// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";

contract JoyfeWhitelist is Ownable {

    enum PlayerStatus {
        Unregistered,
        Allowed,
        Banned
    }

    error ZeroAddress();
    error UnauthorizedCaller(address caller);
    error PlayerAlreadyAllowed(address player);
    error PlayerIsBanned(address player);
    error PlayerNotBanned(address player);
    error GameAlreadyConfigured();

    mapping(address => PlayerStatus) private playerStatuses;

    address public game;

    event PlayerAllowed(address indexed player);
    event PlayerBanned(address indexed player);
    event PlayerUnbanned(address indexed player);
    event GameUpdated(address indexed previousGame, address indexed newGame);

    constructor() Ownable(msg.sender) {}

    modifier onlyOwnerOrGame() {
        if (msg.sender != owner() && msg.sender != game) {
            revert UnauthorizedCaller(msg.sender);
        }
        _;
    }

    function setGame(address gameAddress) external onlyOwner {
        if (gameAddress == address(0)) {
            revert ZeroAddress();
        }

        if (game != address(0)) {
            revert GameAlreadyConfigured();
        }

        game = gameAddress;

        emit GameUpdated(address(0), gameAddress);
    }

    function allowPlayer(address player) external onlyOwnerOrGame {
        if (player == address(0)) {
            revert ZeroAddress();
        }

        if (playerStatuses[player] == PlayerStatus.Banned) {
            revert PlayerIsBanned(player);
        }

        if (playerStatuses[player] == PlayerStatus.Allowed) {
            revert PlayerAlreadyAllowed(player);
        }

        playerStatuses[player] = PlayerStatus.Allowed;

        emit PlayerAllowed(player);
    }

    function banPlayer(address player) external onlyOwnerOrGame {
        if (player == address(0)) {
            revert ZeroAddress();
        }

        playerStatuses[player] = PlayerStatus.Banned;

        emit PlayerBanned(player);
    }

    function unbanPlayer(address player) external onlyOwner {
        if (player == address(0)) {
            revert ZeroAddress();
        }

        if (playerStatuses[player] != PlayerStatus.Banned) {
            revert PlayerNotBanned(player);
        }

        playerStatuses[player] = PlayerStatus.Unregistered;

        emit PlayerUnbanned(player);
    }

    function isAllowed(address player) external view returns (bool) {
        return playerStatuses[player] == PlayerStatus.Allowed;
    }

    function isBanned(address player) external view returns (bool) {
        return playerStatuses[player] == PlayerStatus.Banned;
    }

    function getPlayerStatus(address player)
        external
        view
        returns (PlayerStatus)
    {
        return playerStatuses[player];
    }
}
