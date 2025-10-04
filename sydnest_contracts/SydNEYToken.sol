// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract SydNEYToken is ERC20, Ownable {
    constructor(uint256 initialSupply) ERC20("SydNESt Token", "SYDNEY") {
        _mint(msg.sender, initialSupply);
    }

    // Function to allow a designated minter (e.g., ContributionManager) to mint tokens
    function mint(address to, uint256 amount) public onlyOwner {
        _mint(to, amount);
    }
}
