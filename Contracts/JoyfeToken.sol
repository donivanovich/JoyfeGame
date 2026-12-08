// SPDX-License-Identifier: MIT
pragma solidity 0.8.24;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";


contract JoyfeToken is ERC20, Ownable {

    error UnauthorizedMinter(address caller);
    error ZeroAddress();

    address public minter;

    event MinterUpdated(address indexed previousMinter, address indexed newMinter);
    event TokensMinted(address indexed to, uint256 amount);

    constructor()
        ERC20("Joyfe Token", "JOY")
        Ownable(msg.sender)
    {}

    modifier onlyMinter() {
        if (msg.sender != minter) {
            revert UnauthorizedMinter(msg.sender);
        }
        _;
    }

    function setMinter(address newMinter) external onlyOwner {
        if (newMinter == address(0)) {
            revert ZeroAddress();
        }

        address previousMinter = minter;
        minter = newMinter;

        emit MinterUpdated(previousMinter, newMinter);
    }


    function mint(address to, uint256 amount) external onlyMinter {
        if (to == address(0)) {
            revert ZeroAddress();
        }

        _mint(to, amount);

        emit TokensMinted(to, amount);
    }
}
