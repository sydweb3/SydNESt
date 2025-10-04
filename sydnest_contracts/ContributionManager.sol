// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./SydNEYToken.sol";

contract ContributionManager is Ownable {
    SydNEYToken public sydneyToken;

    enum ContributionType {
        Event,
        Content,
        Resource,
        Development
    }

    struct Contribution {
        address contributor;
        ContributionType cType;
        string proofURI;
        uint256 score;
        bool isVerified;
        uint256 submissionTime;
    }

    Contribution[] public contributions;

    mapping(address => bool) public isSenateMember;

    event ContributionSubmitted(uint256 indexed contributionId, address indexed contributor, ContributionType cType, string proofURI);
    event ContributionVerified(uint256 indexed contributionId, address indexed verifier, uint256 score);
    event RewardDistributed(uint256 indexed contributionId, address indexed contributor, uint256 amount);

    constructor(address _sydneyTokenAddress) {
        sydneyToken = SydNEYToken(_sydneyTokenAddress);
        // The deployer of this contract is initially the owner and can add senate members
    }

    function addSenateMember(address _member) public onlyOwner {
        isSenateMember[_member] = true;
    }

    function removeSenateMember(address _member) public onlyOwner {
        isSenateMember[_member] = false;
    }

    function submitContribution(ContributionType _cType, string memory _proofURI) public {
        contributions.push(Contribution({
            contributor: msg.sender,
            cType: _cType,
            proofURI: _proofURI,
            score: 0,
            isVerified: false,
            submissionTime: block.timestamp
        }));
        emit ContributionSubmitted(contributions.length - 1, msg.sender, _cType, _proofURI);
    }

    function verifyAndScoreContribution(uint256 _contributionId, uint256 _score) public {
        require(isSenateMember[msg.sender], "Only Senate members can verify contributions");
        require(_contributionId < contributions.length, "Invalid contribution ID");
        require(!contributions[_contributionId].isVerified, "Contribution already verified");
        require(_score > 0, "Score must be positive");

        contributions[_contributionId].score = _score;
        contributions[_contributionId].isVerified = true;
        emit ContributionVerified(_contributionId, msg.sender, _score);
    }

    function distributeReward(uint256 _contributionId) public {
        require(_contributionId < contributions.length, "Invalid contribution ID");
        require(contributions[_contributionId].isVerified, "Contribution not yet verified");
        require(contributions[_contributionId].score > 0, "Contribution has no score");

        address contributor = contributions[_contributionId].contributor;
        uint256 rewardAmount = contributions[_contributionId].score * 10**18; // Example: 1 score = 1 SYDNEY token

        // Ensure the ContributionManager contract is approved to mint tokens
        // In a real scenario, the SydNEYToken contract's owner would be set to this ContributionManager contract
        // or this contract would be granted minter role.
        // For simplicity, assuming `mint` is callable by `onlyOwner` and this contract is the owner of SydNEYToken.
        sydneyToken.mint(contributor, rewardAmount);

        emit RewardDistributed(_contributionId, contributor, rewardAmount);
    }
}
