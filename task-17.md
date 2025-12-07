# Task 17: Configure the Hardhat Network
You need to configure the Hardhat network to deploy the smart contract. To complete this task, modify the /usercode/project-code/hardhat.config.js file as instructed below:

In the module.exports object, add a new networks named property. This property is an object where you can define different Ethereum networks and their configurations.

In the networks object, configure a new localhost named network. Specify the following properties for the localhost network:

url: This is the URL for the local Ethereum node (Hardhat Network). Set it to htttp://0.0.0.0:3000.

chainId: This is the Chain ID for the local network. Set it to 31337(this is the default Chain ID for the Hardhat network).

Open a new terminal in the VS Code and run the following command to start the local Hardhat node:

cd /usercode/project-code
npx hardhat node --hostname 0.0.0.0 --port 3000
Open another terminal in the VS Code. Run the following command to deploy the smart contract on the local Hardhat node:

cd /usercode/project-code
npx hardhat run scripts/deploy.js --network localhost
After successfully running the above command, you’ll see the deployed contract’s info in the first terminal. The information will look like the following image:

Image

If you’re not sure how to proceed, check the Hint tab or the Solution tab.

