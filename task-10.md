# Task 10: List the NFT in the Marketplace
After successfully minting a new NFT, the next step is to list it in the marketplace for sale. Each NFT marketplace has its own listing procedure. However, the following steps are common in every marketplace:

Store NFT details: The details of the listed NFT should be stored in the smart contract.

Pay listing fee: The marketplaces charge a fee to list NFT in their platform.

To list an NFT in the marketplace, modify the /usercode/project-code/contracts/NFTMarketplace.sol file by following the instructions below:

Note: In this task, all code should be written inside the mintNFT() function after the call to the _setTokenURI() function.

Instantiate an object of the NFT struct with the newly minted NFT’s information and store it in _idToNFT.

To pay the listing fee, transfer the listing price (listingPrice) to the contract owner (contractOwner).

Check whether the transfer is successful or not.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

