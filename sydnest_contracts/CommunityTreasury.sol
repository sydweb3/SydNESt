// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "@openzeppelin/contracts/access/Ownable.sol";
import "./SydNEYToken.sol";

contract CommunityTreasury is Ownable {
    SydNEYToken public sydneyToken;

    struct Proposal {
        uint256 id;
        string proposalURI;
        uint256 fundingAmount;
        uint256 votesFor;
        uint256 votesAgainst;
        bool executed;
        mapping(address => bool) hasVoted;
    }

    Proposal[] public proposals;
    uint256 public nextProposalId;

    uint256 public constant QUORUM_PERCENTAGE = 50; // 50% of total SYDNEY supply needed for quorum
    uint256 public constant VOTE_THRESHOLD_PERCENTAGE = 60; // 60% 'for' votes to pass

    event ProposalSubmitted(uint256 indexed proposalId, string proposalURI, uint256 fundingAmount);
    event Voted(uint256 indexed proposalId, address indexed voter, bool support);
    event ProposalExecuted(uint256 indexed proposalId);

    constructor(address _sydneyTokenAddress) {
        sydneyToken = SydNEYToken(_sydneyTokenAddress);
        nextProposalId = 0;
    }

    function deposit() public payable {
        // Allows anyone to deposit ETH into the treasury
    }

    function submitProposal(string memory _proposalURI, uint256 _fundingAmount) public {
        proposals.push(Proposal({
            id: nextProposalId,
            proposalURI: _proposalURI,
            fundingAmount: _fundingAmount,
            votesFor: 0,
            votesAgainst: 0,
            executed: false,
            hasVoted: new mapping(address => bool)
        }));
        emit ProposalSubmitted(nextProposalId, _proposalURI, _fundingAmount);
        nextProposalId++;
    }

    function voteOnProposal(uint256 _proposalId, bool _support) public {
        require(_proposalId < proposals.length, "Invalid proposal ID");
        Proposal storage proposal = proposals[_proposalId];
        require(!proposal.executed, "Proposal already executed");
        require(!proposal.hasVoted[msg.sender], "Already voted on this proposal");

        uint256 voterBalance = sydneyToken.balanceOf(msg.sender);
        require(voterBalance > 0, "Voter must hold SYDNEY tokens");

        proposal.hasVoted[msg.sender] = true;

        if (_support) {
            proposal.votesFor += voterBalance;
        } else {
            proposal.votesAgainst += voterBalance;
        }

        emit Voted(_proposalId, msg.sender, _support);
    }

    function executeProposal(uint256 _proposalId) public onlyOwner {
        require(_proposalId < proposals.length, "Invalid proposal ID");
        Proposal storage proposal = proposals[_proposalId];
        require(!proposal.executed, "Proposal already executed");

        uint256 totalVotes = proposal.votesFor + proposal.votesAgainst;
        uint256 totalTokenSupply = sydneyToken.totalSupply();

        // Check Quorum
        require(totalVotes * 100 >= totalTokenSupply * QUORUM_PERCENTAGE, "Quorum not met");

        // Check Vote Threshold
        require(proposal.votesFor * 100 >= totalVotes * VOTE_THRESHOLD_PERCENTAGE, "Proposal did not pass vote threshold");

        proposal.executed = true;

        // Transfer funds (assuming ETH for now, can be extended for other tokens)
        payable(owner()).transfer(proposal.fundingAmount); // For simplicity, sending to owner. In real dApp, this would be to project team address.

        emit ProposalExecuted(_proposalId);
    }
}
