# Task 15: Unit Test the Smart Contract
After developing the smart contract, it’s essential to perform unit testing of each contract function. Due to the immutable nature of the Ethereum blockchain, it’s not possible to update the smart contract after deployment.

A unit test file has already been provided in the /usercode/project-code/test/NFTMarketplace.js file. The test suite is developed using the Hardhat and Chai frameworks.

Let’s break down the key components and functionalities of the code:

Contract deployment fixture: The deploySmartContractFixture() function is a fixture that deploys the NFT marketplace contract and returns relevant information such as the contract instance, owner’s signer, user1’s signer, user2’s signer, and the listing price.

Minting NFTs: The first test case, mintNFT(), checks if the contract allows the minting of a new NFT. It connects to user1 and mints a new NFT by calling the mintNFT() function. It then checks if the NFT has been minted successfully by querying the list of all NFTs and verifying the owner.

Getting all NFTs: The second test case, getAllNFTs(), tests the functionality of retrieving all NFTs from the marketplace. It mints a couple of NFTs for different users and checks if the getAllNFTs() function returns the correct number of NFTs.

Getting user’s NFTs: The third test case, getMyNFTs(), checks if the getMyNFTs() function correctly returns NFTs owned by the caller. It mints NFTs for different users and then queries the NFTs owned by user1, verifying the correctness of the returned data.

Buying NFTs: The fourth test case, buyNFT(), tests the functionality of allowing a user (user2) to buy an NFT from another user (user1). It first mints an NFT, retrieves its ID, and then initiates a purchase by calling the buyNFT() function. After the purchase, it checks if the NFT has been successfully transferred to the buyer (user2).

To complete this task, run the provided unit test file and verify that your smart contract works properly.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

