# SydNESt dApp

This is the frontend application for the SydNESt community contribution and reward platform.

## Overview

SydNESt is a Web3 platform designed for Sydney's blockchain enthusiasts to contribute to the local ecosystem and earn $SYDNEY governance tokens. The dApp provides interfaces for:

- **Contribution Submission**: Submit proof of contributions (events, content, resources, development)
- **Contribution Tracking**: View your contribution history and verification status
- **Community Governance**: Vote on project proposals using $SYDNEY tokens
- **Opera House Pass**: Display your soul-bound NFT representing your community status

## Features

### Current Implementation

- **Wallet Connection**: Connect your Web3 wallet to interact with the platform
- **Contribution Dashboard**: View and manage your contributions
- **Proposal Voting**: Participate in community governance
- **Token Balance Display**: See your $SYDNEY token holdings
- **Responsive Design**: Works seamlessly on desktop and mobile devices

### Technology Stack

- **React 18**: Modern React with hooks
- **Vite**: Fast build tool and development server
- **Tailwind CSS**: Utility-first CSS framework
- **shadcn/ui**: High-quality UI components
- **Lucide Icons**: Beautiful icon library

## Getting Started

### Prerequisites

- Node.js 22.13.0 or higher
- pnpm package manager

### Installation

```bash
cd sydnest-dapp
pnpm install
```

### Development

Start the development server:

```bash
pnpm run dev
```

The application will be available at `http://localhost:5173`

### Build

Create a production build:

```bash
pnpm run build
```

### Preview Production Build

```bash
pnpm run preview
```

## Integration with Smart Contracts

To integrate this dApp with the SydNESt smart contracts, you'll need to:

1. **Install Web3 Libraries**:
   ```bash
   pnpm add ethers@^6.0.0
   ```

2. **Add Contract ABIs**: Place the compiled contract ABIs in `src/contracts/`

3. **Configure Contract Addresses**: Create a `src/config/contracts.js` file with deployed contract addresses

4. **Implement Web3 Hooks**: Create custom hooks in `src/hooks/` for contract interactions:
   - `useWallet.js`: Wallet connection and management
   - `useContributions.js`: Contribution submission and retrieval
   - `useProposals.js`: Proposal voting and management
   - `useToken.js`: $SYDNEY token balance and transfers

## Project Structure

```
sydnest-dapp/
├── public/              # Static assets
├── src/
│   ├── assets/         # Images and media files
│   ├── components/
│   │   └── ui/         # shadcn/ui components
│   ├── hooks/          # Custom React hooks
│   ├── lib/            # Utility functions
│   ├── App.jsx         # Main application component
│   ├── App.css         # Global styles
│   └── main.jsx        # Application entry point
├── index.html          # HTML template
├── package.json        # Dependencies and scripts
└── vite.config.js      # Vite configuration
```

## Future Enhancements

- [ ] Full Web3 wallet integration (MetaMask, WalletConnect)
- [ ] Real-time contract interaction
- [ ] IPFS integration for contribution proof storage
- [ ] Senate member verification interface
- [ ] Opera House Pass NFT viewer
- [ ] Contribution analytics and leaderboards
- [ ] Multi-language support
- [ ] Dark mode toggle

## Contributing

Contributions to the SydNESt dApp are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Submit a pull request

## License

MIT License - see LICENSE file for details

## Contact

For questions or support, please reach out to the SydNESt community.
