// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract MockERC20 is ERC20 {
    constructor() ERC20("Mock Token", "MTK") {}

    // A simple function to give yourself tokens for testing
    function mint(address to, uint256 amount) external {
        _mint(to, amount);
    }
}