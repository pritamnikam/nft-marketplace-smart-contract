# Task 8: Mint NFT-I
You need to define a function to mint new NFTs. To define the function in the /usercode/project-code/contracts/NFTMarketplace.sol file, follow the instructions below:

Define a mintNFT() named function.

This function will be called from outside the smart contract, so add a public modifier.

This function will receive Ether, so add a payable modifier.

The mintNFT() function requires the following two parameters:

tokenURI: To reduce the smart contract size and execution fee, it’s recommended to store the NFT metadata in an external database. To access this external information, a unique URI is needed that points to that specific metadata. This unique URI is called tokenURI. It is of the string type. Because the value of tokenURI is only needed during the execution of the smart contract, it’s efficient to store this value in memory.

price: It represents the price of the NFT. It is of the uint256 type. Include this parameter in the mintNFT() function.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.