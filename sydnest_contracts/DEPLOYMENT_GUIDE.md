# SydNESt Smart Contracts Deployment Guide

This guide provides step-by-step instructions for deploying the SydNESt smart contracts to an Ethereum-compatible blockchain.

## Prerequisites

Before deploying the contracts, ensure you have:

1. **Node.js and npm** installed (version 16 or higher)
2. **Hardhat** or **Foundry** development environment
3. **Wallet with test/mainnet ETH** for deployment
4. **RPC endpoint** for your target network (e.g., Infura, Alchemy)

## Contract Overview

The SydNESt ecosystem consists of four main contracts:

1. **SydNEYToken.sol**: ERC-20 governance token
2. **ContributionManager.sol**: Manages contribution submissions and rewards
3. **CommunityTreasury.sol**: Handles proposal voting and funding
4. **OperaHousePass.sol**: Soul-bound NFT for community members

## Setup Instructions

### 1. Install Dependencies

```bash
npm install --save-dev hardhat @nomicfoundation/hardhat-toolbox
npm install @openzeppelin/contracts
```

### 2. Initialize Hardhat Project

```bash
npx hardhat init
```

Select "Create a JavaScript project" and follow the prompts.

### 3. Configure Hardhat

Edit `hardhat.config.js`:

```javascript
require("@nomicfoundation/hardhat-toolbox");
require('dotenv').config();

module.exports = {
  solidity: {
    version: "0.8.20",
    settings: {
      optimizer: {
        enabled: true,
        runs: 200
      }
    }
  },
  networks: {
    sepolia: {
      url: process.env.SEPOLIA_RPC_URL,
      accounts: [process.env.PRIVATE_KEY]
    },
    mainnet: {
      url: process.env.MAINNET_RPC_URL,
      accounts: [process.env.PRIVATE_KEY]
    }
  },
  etherscan: {
    apiKey: process.env.ETHERSCAN_API_KEY
  }
};
```

### 4. Create Environment Variables

Create a `.env` file in the project root:

```
PRIVATE_KEY=your_wallet_private_key
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/your_infura_key
MAINNET_RPC_URL=https://mainnet.infura.io/v3/your_infura_key
ETHERSCAN_API_KEY=your_etherscan_api_key
```

**⚠️ IMPORTANT**: Never commit your `.env` file to version control!

## Deployment Steps

### 1. Create Deployment Script

Create `scripts/deploy.js`:

```javascript
const hre = require("hardhat");

async function main() {
  const [deployer] = await hre.ethers.getSigners();
  console.log("Deploying contracts with account:", deployer.address);

  // Deploy SydNEYToken
  const initialSupply = hre.ethers.parseEther("1000000"); // 1 million tokens
  const SydNEYToken = await hre.ethers.getContractFactory("SydNEYToken");
  const sydneyToken = await SydNEYToken.deploy(initialSupply);
  await sydneyToken.waitForDeployment();
  console.log("SydNEYToken deployed to:", await sydneyToken.getAddress());

  // Deploy ContributionManager
  const ContributionManager = await hre.ethers.getContractFactory("ContributionManager");
  const contributionManager = await ContributionManager.deploy(await sydneyToken.getAddress());
  await contributionManager.waitForDeployment();
  console.log("ContributionManager deployed to:", await contributionManager.getAddress());

  // Deploy CommunityTreasury
  const CommunityTreasury = await hre.ethers.getContractFactory("CommunityTreasury");
  const communityTreasury = await CommunityTreasury.deploy(await sydneyToken.getAddress());
  await communityTreasury.waitForDeployment();
  console.log("CommunityTreasury deployed to:", await communityTreasury.getAddress());

  // Deploy OperaHousePass
  const OperaHousePass = await hre.ethers.getContractFactory("OperaHousePass");
  const operaHousePass = await OperaHousePass.deploy();
  await operaHousePass.waitForDeployment();
  console.log("OperaHousePass deployed to:", await operaHousePass.getAddress());

  // Transfer ownership of SydNEYToken to ContributionManager
  await sydneyToken.transferOwnership(await contributionManager.getAddress());
  console.log("SydNEYToken ownership transferred to ContributionManager");

  // Save deployment addresses
  const addresses = {
    SydNEYToken: await sydneyToken.getAddress(),
    ContributionManager: await contributionManager.getAddress(),
    CommunityTreasury: await communityTreasury.getAddress(),
    OperaHousePass: await operaHousePass.getAddress()
  };

  console.log("\nDeployment Summary:");
  console.log(JSON.stringify(addresses, null, 2));
}

main()
  .then(() => process.exit(0))
  .catch((error) => {
    console.error(error);
    process.exit(1);
  });
```

### 2. Deploy to Testnet (Sepolia)

```bash
npx hardhat run scripts/deploy.js --network sepolia
```

### 3. Verify Contracts on Etherscan

```bash
npx hardhat verify --network sepolia <CONTRACT_ADDRESS> <CONSTRUCTOR_ARGS>
```

Example:
```bash
npx hardhat verify --network sepolia 0x123... "1000000000000000000000000"
```

## Post-Deployment Configuration

### 1. Add Senate Members

Call `addSenateMember()` on the ContributionManager contract:

```javascript
const contributionManager = await hre.ethers.getContractAt(
  "ContributionManager",
  "0x..."
);
await contributionManager.addSenateMember("0xSenateAddress1");
await contributionManager.addSenateMember("0xSenateAddress2");
```

### 2. Fund Community Treasury

Send ETH to the CommunityTreasury contract:

```javascript
const tx = await deployer.sendTransaction({
  to: "0xCommunityTreasuryAddress",
  value: hre.ethers.parseEther("10.0")
});
await tx.wait();
```

### 3. Distribute Initial $SYDNEY Tokens

Transfer tokens to early contributors or liquidity pools:

```javascript
const sydneyToken = await hre.ethers.getContractAt("SydNEYToken", "0x...");
await sydneyToken.transfer("0xRecipient", hre.ethers.parseEther("1000"));
```

## Testing

Before deploying to mainnet, thoroughly test all contracts:

```bash
npx hardhat test
```

Create test files in `test/` directory:

```javascript
const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("SydNESt Contracts", function() {
  it("Should deploy all contracts", async function() {
    // Test deployment
  });

  it("Should submit and verify contribution", async function() {
    // Test contribution flow
  });

  it("Should vote on proposals", async function() {
    // Test voting mechanism
  });
});
```

## Security Considerations

1. **Audit Contracts**: Have contracts audited by a professional security firm before mainnet deployment
2. **Use Multi-Sig**: Consider using a multi-signature wallet for contract ownership
3. **Implement Timelock**: Add a timelock mechanism for critical operations
4. **Rate Limiting**: Implement rate limiting for contribution submissions
5. **Access Control**: Carefully manage Senate member permissions

## Mainnet Deployment Checklist

- [ ] All contracts thoroughly tested on testnet
- [ ] Security audit completed
- [ ] Multi-sig wallet configured
- [ ] Senate members identified and verified
- [ ] Initial token distribution plan finalized
- [ ] Community treasury funding secured
- [ ] Emergency pause mechanisms tested
- [ ] Documentation complete
- [ ] Frontend integration tested
- [ ] Community announcement prepared

## Troubleshooting

### Common Issues

**Issue**: "Insufficient funds for gas"
- **Solution**: Ensure your wallet has enough ETH for deployment

**Issue**: "Contract verification failed"
- **Solution**: Check constructor arguments match deployment parameters

**Issue**: "Transaction reverted"
- **Solution**: Review contract logic and ensure all requirements are met

## Support

For deployment assistance or questions:
- Review the contract source code
- Check Hardhat documentation: https://hardhat.org/
- Consult OpenZeppelin guides: https://docs.openzeppelin.com/

## License

MIT License
