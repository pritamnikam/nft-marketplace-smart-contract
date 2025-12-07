# Task 12: Retrieve All NFTs
You need to define a function to retrieve all the listed NFTs from the smart contract. For this purpose, modify the /usercode/project-code/contracts/NFTMarketplace.sol file by following the instructions below:

Define a new getAllNFTs() named function keeping the following points in mind:

Add a public modifier because this function will be called from outside the smart contract.

This function won’t modify any data in the smart contract. It’ll just retrieve information, so add a view modifier.

The function will return an array of the NFT struct, which will be stored in memory. Include the necessary return type in the function definition.

The getAllNFTs() function should do the following:

Get the total number of minted NFTs and assign the value to a new totalItemCount named variable.

Define a items named dynamic array of NFT structs, with a size equal to the totalItemCount variable. This array should store data in memory.

Iterate through the _idToNFT mapping and store each NFT detail in the items array.

Finally, return the items array.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

