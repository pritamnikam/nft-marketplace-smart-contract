# Task 14: Implement NFT Trading
You need to define a function to let the users trade NFTs in the marketplace. For this purpose, modify the /usercode/project-code/contracts/NFTMarketplace.sol file by following the instructions below:

Define a new buyNFT() named function keeping the following points in mind:

This function takes the NFT’s id variable as its parameter.

Add a public modifier because this function will be called from outside the smart contract.

Add a payable modifier because this function will transfer Ether.

The buyNFT() function should do the following:

Retrieve the price of the NFT with the given id variable and assign the value to a new price named variable of the uint256 type.

Retrieve the owner of the NFT with the given id variable and assign the value to a new seller named variable of the address type. You’ll send Ether to the seller (in the seller variable), so add a payable modifier.

Check whether the amount sent with the transaction matches the NFT’s price variable.

Update the owner of the NFT to the buyer.

Transfer ownership of the NFT from the seller to the buyer.

Transfer the payment to the seller.

Finally, check whether the payment transfer was successful.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

