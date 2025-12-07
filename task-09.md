# Task 9: Mint NFT-II
The ERC721URIStorage.sol smart contract provides the following functions (you need to call these functions to successfully mint an NFT):

_safeMint(): This function helps securely mint a new NFT. It requires two parameters:
- The NFT owner’s address
- A unique ID to efficiently identify each newly minted NFT. You’ll increment the value of the _nftIds variable. Later, you’ll use this incremented value as a unique ID to mint a new NFT.

_setTokenURI(): This function helps associate metadata with the newly minted NFT. This also requires two parameters:
- NFT ID
- Token URI
To call the above functions in the /usercode/project-code/contracts/NFTMarketplace.sol file, follow the instructions below:

Note: In this task, all code should be written inside the mintNFT() function.

To call the _safeMint() function, first increment the value of the _nftIds parameter to obtain the unique ID for the new NFT.

To call the _setTokenURI(), use the passed tokenURI as the second parameter.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.