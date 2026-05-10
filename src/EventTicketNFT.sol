// SPDX-License-Identifier: MIT
pragma solidity ^0.8.33;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract EventTicketNFT is ERC721, Ownable {
    uint256 public nextTokenId;
    uint256 public constant MAX_PER_WALLET = 2;
    uint256 public ethPrice = 0.01 ether;
    uint256 public tokenPrice = 10 * 10**18; // 10 Custom Tokens
    
    IERC20 public paymentToken;
    mapping(address => uint256) public ticketsPerWallet;

    constructor(address _paymentToken) ERC721("EventTicket", "ETKT") Ownable(msg.sender) {
        paymentToken = IERC20(_paymentToken);
    }

    // Mint using ETH
    function mintWithETH() external payable {
        require(msg.value >= ethPrice, "Insufficient ETH");
        _performMint(msg.sender);
    }

    // Mint using ERC20
    function mintWithToken() external {
        require(paymentToken.transferFrom(msg.sender, address(this), tokenPrice), "Transfer failed");
        _performMint(msg.sender);
    }

    function _performMint(address to) internal {
        require(ticketsPerWallet[to] < MAX_PER_WALLET, "Wallet limit reached");
        uint256 tokenId = nextTokenId;
        nextTokenId++;
        ticketsPerWallet[to]++;
        _safeMint(to, tokenId);
    }

    function withdraw() external onlyOwner {
        payable(owner()).transfer(address(this).balance);
        paymentToken.transfer(owner(), paymentToken.balanceOf(address(this)));
    }
}