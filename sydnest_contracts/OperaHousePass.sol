// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

contract OperaHousePass is ERC721, Ownable {
    constructor() ERC721("Opera House Pass", "OHP") {}

    // Mapping to store metadata for each token ID
    mapping(uint256 => string) private _tokenContributionHistoryHash;
    mapping(uint256 => uint256) private _tokenSydneyTokenBalance;

    // Function to mint a new Opera House Pass (Soul-Bound NFT)
    function mintPass(address recipient, uint256 tokenId, string memory contributionHistoryHash, uint256 sydneyTokenBalance) public onlyOwner {
        _mint(recipient, tokenId);
        _setTokenURI(tokenId, ""); // Can set a base URI later for metadata
        _tokenContributionHistoryHash[tokenId] = contributionHistoryHash;
        _tokenSydneyTokenBalance[tokenId] = sydneyTokenBalance;
    }

    // Function to update the metadata of an existing Opera House Pass
    function updatePass(uint256 tokenId, string memory newContributionHistoryHash, uint256 newSydneyTokenBalance) public onlyOwner {
        require(_exists(tokenId), "ERC721: token ID not found");
        _tokenContributionHistoryHash[tokenId] = newContributionHistoryHash;
        _tokenSydneyTokenBalance[tokenId] = newSydneyTokenBalance;
    }

    // Override _beforeTokenTransfer to prevent transfers (making it soul-bound)
    function _beforeTokenTransfer(address from, address to, uint256 tokenId) internal virtual override {
        require(from == address(0) || to == address(0), "OperaHousePass: Token is soul-bound and cannot be transferred");
        super._beforeTokenTransfer(from, to, tokenId);
    }

    // Getter functions for metadata
    function getContributionHistoryHash(uint256 tokenId) public view returns (string memory) {
        require(_exists(tokenId), "ERC721: token ID not found");
        return _tokenContributionHistoryHash[tokenId];
    }

    function getSydneyTokenBalance(uint256 tokenId) public view returns (uint256) {
        require(_exists(tokenId), "ERC721: token ID not found");
        return _tokenSydneyTokenBalance[tokenId];
    }
}
