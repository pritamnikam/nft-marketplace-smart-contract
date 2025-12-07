# NFT Marketplace Smart Contract

A comprehensive Ethereum smart contract implementation for an NFT marketplace enabling users to mint, list, and trade Non-Fungible Tokens (NFTs) with secure payment handling.

## 📋 Table of Contents

- [Overview](#overview)
- [Features](#features)
- [Project Structure](#project-structure)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Configuration](#configuration)
- [Usage](#usage)
- [Smart Contract Functions](#smart-contract-functions)
- [Testing](#testing)
- [Deployment](#deployment)
- [Security Considerations](#security-considerations)
- [Contributing](#contributing)
- [License](#license)

## 🎯 Overview

**NFT Marketplace Smart Contract** is a production-ready Ethereum smart contract built with Solidity that enables a decentralized marketplace for Non-Fungible Tokens. The contract implements the ERC721 standard with URI storage capabilities, allowing users to mint, list, and purchase NFTs while collecting listing fees for marketplace sustainability.

### Project Title
**EduNFT Marketplace** - A decentralized platform for educational NFT trading

### Short Description
A secure, gas-optimized smart contract for NFT marketplace operations including minting, listing, and peer-to-peer trading with built-in fee management.

## ✨ Features

- **NFT Minting**: Create and mint new NFTs with metadata URI support
- **Marketplace Listing**: List NFTs for sale with custom pricing
- **Peer-to-Peer Trading**: Direct NFT transfers between buyers and sellers
- **Fee Management**: Automated listing fee collection for marketplace sustainability
- **Query Functions**: Retrieve all NFTs or user-specific holdings
- **ERC721 Compliance**: Full support for ERC721 NFT standard with metadata storage
- **Secure Payments**: Ether transfers with validation and error handling
- **Event Logging**: NFTListed events for transaction tracking and indexing

## 📁 Project Structure

```
├── contracts/
│   └── NFTMarketplace.sol       # Main smart contract
├── scripts/
│   └── deploy.js                # Deployment script
├── test/
│   └── NFTMarketplace.js         # Test suite
├── hardhat.config.js            # Hardhat configuration
├── package.json                 # Project dependencies
├── .gitignore                   # Git ignore rules
├── .env.example                 # Environment variables template
├── README.md                    # This file
└── LICENSE                      # MIT License
```

## 📦 Prerequisites

- Node.js (v14.0.0 or higher)
- npm or yarn package manager
- Git
- Ethereum wallet (e.g., MetaMask) for testing on testnet

## 🚀 Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/pritamnikam/nft-marketplace-smart-contract.git
   cd nft-marketplace-smart-contract
   ```

2. **Install dependencies**
   ```bash
   npm install
   ```

3. **Create environment file**
   ```bash
   cp .env.example .env
   ```

4. **Configure environment variables** (see [Configuration](#configuration))

## ⚙️ Configuration

Create a `.env` file in the root directory with the following variables:

```env
# Network RPC URLs
SEPOLIA_RPC_URL=https://sepolia.infura.io/v3/YOUR_INFURA_KEY
MAINNET_RPC_URL=https://mainnet.infura.io/v3/YOUR_INFURA_KEY

# Private Keys (never commit these!)
PRIVATE_KEY=your_private_key_here

# Etherscan API Key for contract verification
ETHERSCAN_API_KEY=your_etherscan_api_key

# Contract Parameters
LISTING_PRICE_WEI=10000000
```

**Important**: Never commit `.env` file to version control. Use `.env.example` as a template.

## 💻 Usage

### Compile Smart Contracts

```bash
npx hardhat compile
```

### Run Tests

```bash
npx hardhat test
```

### Deploy to Local Network

```bash
npx hardhat run scripts/deploy.js
```

### Deploy to Sepolia Testnet

```bash
npx hardhat run scripts/deploy.js --network sepolia
```

### Interact with Contract

Use Hardhat console for testing interactions:

```bash
npx hardhat console --network sepolia
```

Example interactions:
```javascript
const nftMarketplace = await ethers.getContractAt("NFTMarketplace", "0x...");
await nftMarketplace.mintNFT("ipfs://QmHash...", ethers.parseEther("1.0"));
const allNFTs = await nftMarketplace.getAllNFTs();
```

## 📝 Smart Contract Functions

### `mintNFT(string memory tokenURI, uint256 price)`
Mints a new NFT and lists it on the marketplace.

**Parameters:**
- `tokenURI`: IPFS URI containing NFT metadata
- `price`: Selling price in wei

**Requirements:**
- Caller must send ETH equal to `listingPrice`
- Valid URI must be provided

---

### `getAllNFTs() → NFT[]`
Returns all NFTs currently listed on the marketplace.

**Returns:**
- Array of NFT structs with complete marketplace data

---

### `getMyNFTs() → NFT[]`
Returns all NFTs owned by the calling address.

**Returns:**
- Array of NFT structs owned by caller

---

### `buyNFT(uint256 id)`
Purchases an NFT from the marketplace.

**Parameters:**
- `id`: ID of the NFT to purchase

**Requirements:**
- Caller must send ETH equal to NFT's listed price
- NFT must exist in the marketplace

---

## 🧪 Testing

Run the full test suite:

```bash
npx hardhat test
```

Run specific test file:

```bash
npx hardhat test test/NFTMarketplace.js
```

Run tests with coverage:

```bash
npx hardhat coverage
```

## 🌐 Deployment

### Deploy to Sepolia Testnet

1. Ensure `.env` is properly configured
2. Run deployment script:
   ```bash
   npx hardhat run scripts/deploy.js --network sepolia
   ```
3. Verify contract on Etherscan:
   ```bash
   npx hardhat verify --network sepolia DEPLOYED_CONTRACT_ADDRESS
   ```

### Deploy to Mainnet

**⚠️ Warning**: Always thoroughly test on testnet first!

```bash
npx hardhat run scripts/deploy.js --network mainnet
```

## 🔒 Security Considerations

- **Reentrancy**: Uses CEE pattern (`call{}("")`) for secure Ether transfers
- **Access Control**: Only contract owner can withdraw listing fees
- **Input Validation**: Price and payment amounts are validated
- **Upgradeable Pattern**: Consider proxy patterns for future contract updates
- **Gas Optimization**: Efficient storage patterns and loop designs
- **Testing**: Comprehensive test suite covers all functions and edge cases

### Known Limitations

- Single owner architecture - consider DAO governance for decentralization
- No pause/freeze functionality - implement for emergency stops
- Linear array iteration - consider alternative data structures for scalability
- No royalty system - implement for creator benefits

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit changes (`git commit -m 'Add amazing feature'`)
4. Push to branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 📚 Resources

- [Solidity Documentation](https://docs.soliditylang.org/)
- [OpenZeppelin Contracts](https://docs.openzeppelin.com/contracts/)
- [Hardhat Documentation](https://hardhat.org/docs)
- [ERC721 Standard](https://eips.ethereum.org/EIPS/eip-721)
- [Ethereum Development Documentation](https://ethereum.org/en/developers/docs/)

## 💬 Support

For questions or issues, please:
- Open an issue on GitHub
- Check existing documentation
- Consult Ethereum development forums

## 🔗 Links

- **GitHub**: [https://github.com/yourusername/nft-marketplace-smart-contract](https://github.com/yourusername/nft-marketplace-smart-contract)
- **Contract Address** (Sepolia): Will be updated after deployment
- **Etherscan**: https://sepolia.etherscan.io/

---

**Happy coding! 🚀**
