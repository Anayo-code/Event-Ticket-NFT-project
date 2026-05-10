// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import "forge-std/Test.sol";
import "../src/EventTicketNFT.sol";
import "./mocks/MockERC20.sol"; // Create a simple mock for testing

contract EventTicketTest is Test {
    EventTicketNFT nft;
    MockERC20 token;
    address user = address(1);

    function setUp() public {
        token = new MockERC20();
        nft = new EventTicketNFT(address(token));
        token.mint(user, 100 * 10**18);
    }

    function testMintLimit() public {
        vm.startPrank(user);
        token.approve(address(nft), 30 * 10**18);
        
        nft.mintWithToken(); // 1
        nft.mintWithToken(); // 2
        
        vm.expectRevert("Wallet limit reached");
        nft.mintWithToken(); // Should fail
        vm.stopPrank();
    }
}