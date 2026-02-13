// import { ethers } from "hardhat";
import { network } from "hardhat";

const { ethers } = await network.connect({
  network: "hardhatOp",
  chainType: "op",
});


async function main() {
  console.log('Starting deployment of Attendance contract...');

  // In Hardhat 3, ethers is automatically tied to the network 
  // you specify in the terminal command.
  const Attendance = await ethers.getContractFactory('Attendance');

  // Deploy the contract
  const attendance = await Attendance.deploy();

  // Wait for the deployment to finish (Ethers v6 syntax)
  await attendance.waitForDeployment();

  const address = await attendance.getAddress();
  
  console.log('-----------------------------------------');
  console.log(`Success! Attendance deployed to: ${address}`);
  console.log('-----------------------------------------');
}

// Handle errors
main().catch((error) => {
  console.error(error);
  process.exit(1);
});