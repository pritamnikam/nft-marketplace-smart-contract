# Task 13: Retrieve the User’s NFTs
You need to define a function to retrieve all of the listed NFTs of a specific user from the smart contract. For this purpose, modify the /usercode/project-code/contracts/NFTMarketplace.sol file by following the instructions below:

Define a new getMyNFTs() named function, keeping the following points in mind:

This function will be called from outside the smart contract, so add a public modifier.

This function won’t modify any data in the smart contract. It’ll just retrieve information, so add a view modifier.

The function will return an array of the NFT structs, which will be stored in memory. Include the necessary return type in the function definition.

The getMyNFTs() function should do the following:

Get the total number of minted NFTs and assign the value to a new totalItemCount named variable.

Iterate through the _idToNFT mapping and count the NFTs whose owner matches the contract’s caller.

Define a dynamic array of NFT structs called items with a size equal to the count obtained in the previous step. This array should store data in memory. This array will be used to store the NFTs owned by the caller.

Again, iterate through the _idToNFT mapping and check whether the owner of each NFT matches the contract’s caller. If it matches, store the NFT details in the items array.

Finally, return the items array.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

