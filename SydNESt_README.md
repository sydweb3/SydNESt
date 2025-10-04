# SydNESt: Sydney Web3 Community Contribution Platform

![SydNESt Banner](https://via.placeholder.com/1200x300/0066cc/ffffff?text=SydNESt+-+Build+Sydney%27s+Web3+Future+Together)

## Overview

**SydNESt** is a community contribution and reward platform designed for Sydney Web3 enthusiasts. It quantifies members' contributions to the local Web3 ecosystem and incentivizes them with **$SYDNEY** governance tokens to collectively incubate and develop local projects.

The platform integrates Sydney's iconic community culture with the Web3 ethos of co-creation and shared ownership, building a "Proof-of-Contribution" network based on the Aster model.

## Key Features

### 🎯 Contribution Mining
Members earn $SYDNEY tokens by contributing to the Sydney Web3 ecosystem through:
- **Event Contributions**: Organizing meetups, hackathons, and workshops
- **Content Contributions**: Writing articles, creating videos, and translating materials
- **Resource Contributions**: Providing venues, consultation, and partnerships
- **Development Contributions**: Building open-source projects and tools

### 🏛️ Community Governance
- Submit and vote on project proposals using $SYDNEY tokens
- Decentralized decision-making for community fund allocation
- Transparent treasury management

### 🎭 Opera House Pass
- Soul-bound NFT representing your community identity
- Showcases your contribution history and status
- Grants access to exclusive events and governance rights

### 🏆 Senate Verification
- Community-elected members verify and score contributions
- Ensures quality and fairness in reward distribution
- Can be extended to decentralized prediction markets

## Project Structure

```
SydNESt/
├── sydnest_contracts/              # Smart contracts
│   ├── SydNEYToken.sol            # ERC-20 governance token
│   ├── ContributionManager.sol    # Contribution management
│   ├── CommunityTreasury.sol      # Treasury and voting
│   ├── OperaHousePass.sol         # Soul-bound NFT
│   ├── package.json               # Contract dependencies
│   └── DEPLOYMENT_GUIDE.md        # Deployment instructions
│
├── sydnest-dapp/                   # Frontend application
│   ├── src/
│   │   ├── App.jsx                # Main application
│   │   ├── components/            # UI components
│   │   └── assets/                # Static assets
│   ├── package.json               # Frontend dependencies
│   └── README.md                  # Frontend documentation
│
├── SydNESt_Project_Documentation.md      # Project overview
├── SydNESt_Smart_Contract_Architecture.md # Contract design
├── SydNESt_Technical_Specification.md    # Technical details
└── SydNESt_README.md                     # This file
```

## Quick Start

### Prerequisites

- **Node.js** 16+ and **npm** or **pnpm**
- **MetaMask** or another Web3 wallet
- **Git** for version control

### 1. Clone the Repository

```bash
git clone https://github.com/your-org/sydnest.git
cd sydnest
```

### 2. Set Up Smart Contracts

```bash
cd sydnest_contracts
npm install
```

Create a `.env` file with your configuration:

```
PRIVATE_KEY=your_wallet_private_key
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/your_infura_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

Deploy to testnet:

```bash
npm run deploy:sepolia
```

For detailed deployment instructions, see [DEPLOYMENT_GUIDE.md](sydnest_contracts/DEPLOYMENT_GUIDE.md).

### 3. Set Up Frontend

```bash
cd ../sydnest-dapp
pnpm install
pnpm run dev
```

The application will be available at `http://localhost:5173`.

## How It Works

### 1. Submit a Contribution

1. Connect your Web3 wallet to the dApp
2. Select your contribution type (Event, Content, Resource, or Development)
3. Provide proof of your contribution (link, document, etc.)
4. Submit the transaction to the blockchain

### 2. Verification Process

1. Your contribution is reviewed by Senate members
2. Senate assigns a score based on impact and quality
3. The score determines your $SYDNEY token reward
4. Tokens are automatically distributed to your wallet

### 3. Participate in Governance

1. Use your $SYDNEY tokens to vote on community proposals
2. Submit your own proposals for new projects
3. Help shape the future of Sydney's Web3 ecosystem

### 4. Earn Your Opera House Pass

1. Accumulate contributions and $SYDNEY tokens
2. Receive a soul-bound NFT showcasing your achievements
3. Gain access to exclusive events and governance privileges

## Token Economics

### $SYDNEY Token

- **Type**: ERC-20 Governance Token
- **Symbol**: $SYDNEY
- **Use Cases**:
  - Vote on community proposals
  - Participate in governance decisions
  - Access exclusive community features
  - Reward mechanism for contributions

### Reward Distribution

- Contribution scores are assigned by Senate members
- Base formula: 1 score point = 1 $SYDNEY token
- Rewards are distributed automatically upon verification
- No pre-mining or ICO - all tokens earned through contribution

## Governance Model

### Proposal Lifecycle

1. **Submission**: Any member can submit a proposal with funding request
2. **Discussion**: Community discusses proposal details
3. **Voting**: $SYDNEY holders vote (voting power = token holdings)
4. **Execution**: If quorum (50%) and threshold (60% approval) are met, proposal passes
5. **Implementation**: Approved projects receive funding from community treasury

### Senate Members

- Elected by the community
- Responsible for verifying and scoring contributions
- Can be added or removed through governance
- Expected to act in the best interest of the community

## Technology Stack

### Smart Contracts
- **Solidity** 0.8.20
- **OpenZeppelin** contracts for security
- **Hardhat** for development and deployment

### Frontend
- **React** 18 with hooks
- **Vite** for fast development
- **Tailwind CSS** for styling
- **shadcn/ui** for components
- **ethers.js** for Web3 integration

### Infrastructure
- **IPFS** for decentralized storage
- **Ethereum** or compatible L2 networks
- **The Graph** for data indexing (future)

## Security

- Smart contracts use OpenZeppelin's audited libraries
- Access control implemented for sensitive functions
- Soul-bound NFTs prevent transfer and speculation
- Community multi-sig for treasury management

**⚠️ Important**: This is experimental software. Use at your own risk. Always verify contract addresses before interacting.

## Contributing

We welcome contributions from the community! Here's how you can help:

1. **Code Contributions**: Submit pull requests for improvements
2. **Bug Reports**: Open issues for bugs or unexpected behavior
3. **Feature Requests**: Suggest new features or enhancements
4. **Documentation**: Help improve our documentation
5. **Community Building**: Spread the word about SydNESt

### Development Guidelines

- Follow the existing code style
- Write tests for new features
- Update documentation as needed
- Be respectful and constructive in discussions

## Roadmap

### Phase 1: Foundation (Q2 2025)
- [x] Smart contract development
- [x] Frontend dApp development
- [ ] Testnet deployment
- [ ] Community testing

### Phase 2: Launch (Q3 2025)
- [ ] Security audit
- [ ] Mainnet deployment
- [ ] Initial Senate election
- [ ] First contribution submissions

### Phase 3: Growth (Q4 2025)
- [ ] Mobile app development
- [ ] IPFS integration
- [ ] Advanced analytics
- [ ] Partnership expansion

### Phase 4: Evolution (2026)
- [ ] Multi-chain deployment
- [ ] DAO tooling enhancements
- [ ] Marketplace features
- [ ] International expansion

## Community

- **Website**: [sydnest.io](https://sydnest.io) (coming soon)
- **Discord**: [Join our community](https://discord.gg/sydnest)
- **Twitter**: [@SydNESt_Web3](https://twitter.com/SydNESt_Web3)
- **GitHub**: [github.com/sydnest](https://github.com/sydnest)

## FAQ

### Who can participate in SydNESt?
Anyone interested in contributing to Sydney's Web3 ecosystem! You don't need to be a developer - we value all types of contributions.

### How are contributions verified?
Contributions are verified by Senate members, who are elected by the community. They review proof of contribution and assign scores based on impact and quality.

### Can I sell my Opera House Pass?
No, the Opera House Pass is a soul-bound token (SBT) that cannot be transferred or sold. It represents your personal contribution history and community status.

### What can I do with $SYDNEY tokens?
$SYDNEY tokens give you voting power in community governance. You can vote on proposals, submit your own proposals, and participate in shaping the ecosystem.

### How is the community treasury funded?
The treasury is initially funded by the founding team and early sponsors. It can also receive donations from community members and a portion of project revenues.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Acknowledgments

- Inspired by the **Aster** protocol and its "behavior as asset" model
- Built on **OpenZeppelin**'s secure smart contract libraries
- Designed for the vibrant **Sydney Web3 community**

## Disclaimer

SydNESt is experimental software provided "as is" without warranty of any kind. The $SYDNEY token is a governance token and should not be considered an investment. Always do your own research and never invest more than you can afford to lose.

---

**Built with ❤️ in Sydney | Powered by Web3**
