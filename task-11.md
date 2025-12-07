# Task 11: Define and Emit the Listing Event
After successfully listing the NFT in the marketplace, an event should be emitted so the external applications can be notified of the listing process.

To define an event in the /usercode/project-code/contracts/NFTMarketplace.sol file, follow the instructions below:

After the definition of the NFT struct, define an event called NFTListed using the event keyword, and include the parameters of the NFT struct in it.

For efficient filtering of the events, index the id parameter of the NFTListed event.

At the end of the mintNFT() function emit the NFTListed event.

If you’re not sure how to proceed, check the Hint tab or the Solution tab.