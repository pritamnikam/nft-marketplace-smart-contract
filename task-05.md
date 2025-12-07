# Task 5: Define Global Variables
You need to define the following global variables in the /usercode/project-code/contracts/NFTMarketplace.sol smart contract:

_nftIds: This will be used to store the unique ID of each minted NFT.
contractOwner: This will store the marketplace owner’s address.
listingPrice: While minting a new NFT in the marketplace for sale, a listing fee has to be paid to the contract owner. You need to define this variable to store the listing price.

To define the global variables in the /usercode/project-code/contracts/NFTMarketplace.sol file, follow the instructions below:

Define a private variable _nftIds of type uint256.
Define a contractOwner named variable of the address type. Add a payable modifier because this address will receive Ether.
Inside the constructor() function, set the contractOwner variable to the address deploying the contract.
Define a listingPrice named variable of the public type.
Initialize the listingPrice variable with the 10000000 wei value.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.