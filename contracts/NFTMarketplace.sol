// SPDX-License-Identifier: MIT

pragma solidity 0.8.24;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

/// @title NFTMarketplace
/// @notice A smart contract for managing an NFT marketplace with minting, listing, and trading capabilities
contract NFTMarketplace is ERC721URIStorage {
    /// @notice Counter for tracking unique NFT IDs
    uint256 private _nftIds;
    
    /// @notice Address of the marketplace owner who receives listing fees
    address payable contractOwner;
    
    /// @notice Fee required to list an NFT on the marketplace (in wei)
    uint256 public listingPrice = 10000000 wei;

    /// @notice Struct representing an NFT in the marketplace
    struct NFT {
        /// @notice Unique identifier for the NFT
        uint256 id;
        
        /// @notice Address of the smart contract managing this NFT
        address payable contractAddress;
        
        /// @notice Current owner of the NFT
        address payable owner;
        
        /// @notice Selling price of the NFT in wei
        uint256 price;
    }

    /// @notice Event emitted when an NFT is listed on the marketplace
    /// @param id The unique ID of the listed NFT
    /// @param contractAddress The address of the NFT contract
    /// @param owner The address of the NFT owner
    /// @param price The listing price of the NFT
    event NFTListed(
        uint256 indexed id,
        address contractAddress,
        address owner,
        uint256 price
    );

    /// @notice Mapping to store NFT data by NFT ID
    mapping(uint256 => NFT) private _idToNFT;

    /// @notice Initializes the NFT marketplace contract and sets the contract owner
    constructor() ERC721("Educative NFT", "EDUNFT") {
        contractOwner = payable(msg.sender);
    }

    /// @notice Mints a new NFT and lists it on the marketplace
    /// @param tokenURI The metadata URI for the NFT (typically IPFS link)
    /// @param price The selling price of the NFT in wei
    /// @dev Caller must send enough ETH to cover the listing fee
    function mintNFT(string memory tokenURI, uint256 price) public payable {
        _nftIds++;
        uint256 newNftId = _nftIds;

        // Mint the NFT and assign it to the caller
        _safeMint(msg.sender, newNftId);
        _setTokenURI(newNftId, tokenURI);

        // Store the NFT data in the mapping
        _idToNFT[newNftId] = NFT(
            newNftId,
            payable(address(this)),
            payable(msg.sender),
            price
        );

        // Transfer the listing fee to the marketplace owner
        (bool transferFeeSuccess, ) = payable(contractOwner).call{
            value: listingPrice
        }("");

        require(
            transferFeeSuccess,
            "Failed to transfer listing fee to the owner"
        );

        // Emit event to notify that NFT has been listed
        emit NFTListed(
            newNftId, address(this), msg.sender, price
        );
    }

    /// @notice Retrieves all NFTs listed on the marketplace
    /// @return An array of all NFTs currently in the marketplace
    function getAllNFTs() public view returns (NFT[] memory) {
        uint256 totalItemCount = _nftIds;
        NFT[] memory items = new NFT[](totalItemCount);

        // Populate the array with all NFTs
        for (uint256 i = 0; i < totalItemCount; i++) {
            NFT storage currentItem = _idToNFT[i + 1];
            items[i] = currentItem;
        }
        return items;
    }


    /// @notice Retrieves all NFTs owned by the caller
    /// @return An array of NFTs owned by the calling address
    function getMyNFTs() public view returns (NFT[] memory) {
        uint256 totalItemCount = _nftIds;
        uint256 itemCount = 0;

        // Count NFTs owned by the caller
        for (uint256 i = 0; i < totalItemCount; i++) {
            if (_idToNFT[i + 1].owner == msg.sender) {
                itemCount += 1;
            }
        }

        // Create array with the correct size
        NFT[] memory items = new NFT[](itemCount);
        uint256 itemIndex = 0;

        // Populate array with owned NFTs
        for (uint256 i = 0; i < totalItemCount; i++) {
            if (_idToNFT[i + 1].owner == msg.sender) {
                NFT storage currentItem = _idToNFT[i + 1];
                items[itemIndex] = currentItem;
                itemIndex += 1;
            }
        }

        return items;
    }

    /// @notice Purchases an NFT from the marketplace
    /// @param id The ID of the NFT to purchase
    /// @dev The caller must send the exact amount of ETH equal to the NFT's price
    function buyNFT(uint256 id) public payable {
        unit256 price = _idToNFT[id].price;
        address payable seller = _idToNFT[id].owner;

        // Verify that the correct payment amount was sent
        require(price == msg.value, "Incorrect payment amount");

        // Update the owner to the buyer
        _idToNFT[id].owner = payable(msg.sender);
        // Transfer the NFT token from seller to buyer
        _transfer(seller, msg.sender, id);

        // Transfer the payment to the seller
        (bool sellerTransferSuccess, ) = payable(seller).call{
            value: msg.value
        }("");

        require(sellerTransferSuccess, "Transfering ETH failed");
    }
}