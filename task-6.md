# Task 6: Define the NFT Struct
You need to define a custom data type to group NFT-related data together. You can use the struct keyword for this purpose. To define a struct in the /usercode/project-code/contracts/NFTMarketplace.sol file, follow the instructions below:

Define a struct called NFT using the struct keyword.

Define the following variables in the newly defined NFT struct:
id: It stores the unique identifier of the NFT. It’s of the uint256 type.
contractAddress: This variable stores the smart contract address. It’s of the address type. You’ll send Ether to this address so it should also have the payable modifier.
owner: This variable represents the current owner of the NFT. It should have the data types of address and payable.
price: This variable stores the price of the NFT. It should have the type of uint256.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.