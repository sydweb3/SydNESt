# SydNESt Smart Contract Architecture

This document outlines the proposed smart contract architecture for the SydNESt platform, covering the core functionalities described in the project concept.

## 1. Token Contract ($SYDNEY)

An ERC-20 compliant token will serve as the native governance and reward token for the SydNESt ecosystem. It will be used to incentivize contributions and facilitate voting on project proposals.

**Key Features:**
*   **Name:** SydNESt Token
*   **Symbol:** $SYDNEY
*   **Standard:** ERC-20
*   **Supply:** A defined total supply, potentially with a minting mechanism controlled by the `ContributionManager` contract.
*   **Transferability:** Standard ERC-20 transfer functions.

## 2. Contribution Manager Contract

This contract will handle the submission, verification, and reward distribution for community contributions. It will be the central hub for the "Contribution Mining" mechanism.

**Key Features:**
*   **`submitContribution(contributionType, proofURI)`:** Allows members to submit proof of their contributions. `contributionType` could be an enum (e.g., `Event`, `Content`, `Resource`, `Development`). `proofURI` would be a link to evidence (e.g., IPFS hash, URL).
*   **`verifyAndScoreContribution(contributionId, score)`:** Function callable by members of the "Senate" (or a similar whitelisted group) to verify a contribution and assign a score. This could be a multi-signature process or rely on a decentralized oracle network.
*   **`distributeReward(contributionId)`:** Based on the verified score, this function will mint and transfer $SYDNEY tokens to the contributor from the `SydNEYToken` contract.
*   **`Senate` Management:** Functions to add/remove members of the "Senate" or manage the decentralized prediction market integration.

## 3. Community Treasury Contract

This contract will manage the community's funds and facilitate the incubation of new projects through a voting mechanism.

**Key Features:**
*   **`deposit()`:** Allows the founding team, early sponsors, and potentially other contributors to deposit funds (e.g., ETH, stablecoins) into the treasury.
*   **`submitProposal(proposalURI, fundingAmount)`:** Members can submit proposals for new projects, including a URI to the proposal details and the requested funding amount.
*   **`voteOnProposal(proposalId, vote)`:** $SYDNEY token holders can vote on proposals. The voting power could be proportional to their $SYDNEY holdings.
*   **`executeProposal(proposalId)`:** If a proposal receives sufficient votes, this function allows the transfer of funds from the treasury to the project team.
*   **`quorum` and `threshold`:** Parameters to define the minimum number of votes and the percentage of 'yes' votes required for a proposal to pass.

## 4. Opera House Pass NFT Contract

This will be a soul-bound ERC-721 NFT representing a member's identity, credibility, and status within the SydNESt community.

**Key Features:**
*   **Name:** Opera House Pass
*   **Symbol:** OHP
*   **Standard:** ERC-721 (Soul-Bound Token - non-transferable)
*   **`mintPass(recipient, contributionHistoryHash, sydneyTokenBalance)`:** Function to mint an NFT to a member. This should be triggered by significant contribution milestones or $SYDNEY token holdings. The `contributionHistoryHash` and `sydneyTokenBalance` could be stored on-chain or referenced via IPFS.
*   **`updatePass(tokenId, newContributionHistoryHash, newSydneyTokenBalance)`:** Allows updating the metadata of an existing Opera House Pass as a member's contributions or token holdings change.
*   **Non-Transferability:** The contract will prevent transfers of the NFT, ensuring it remains tied to the original recipient's address.

## Interaction Flow

1.  A member performs a contribution (e.g., organizes an event).
2.  The member calls `SydNEStContributionManager.submitContribution()` with proof.
3.  The "Senate" (or prediction market) verifies and scores the contribution via `SydNEStContributionManager.verifyAndScoreContribution()`.
4.  `SydNEStContributionManager` calls `SydNEYToken.mint()` to create new $SYDNEY tokens and transfers them to the contributor.
5.  Members can then use their $SYDNEY tokens to vote on proposals in the `SydNEStCommunityTreasury` contract.
6.  As members accumulate $SYDNEY and contributions, the `OperaHousePass` contract mints or updates their soul-bound NFT.

This architecture provides a robust framework for the SydNESt platform, ensuring transparency, decentralization, and incentivization of community contributions.
