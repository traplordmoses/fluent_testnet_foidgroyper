// script/Deploy.s.sol
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Script.sol";
import {MyToken} from "../src/MyToken.sol";

contract Deploy is Script {
    function run() external {
        uint256 pk = vm.envUint("PRIVATE_KEY");  // export PRIVATE_KEY=0x...
        vm.startBroadcast(pk);

        address owner = vm.addr(pk);
        string memory name   = "FoidGroyper65FagTalk";
        string memory symbol = "FG65FT";

        // 65,656,565 tokens with 18 decimals
        uint256 initialSupply = 65_656_565 ether;

        // constructor(string name, string symbol, address initialOwner, uint256 initialSupply)
        MyToken token = new MyToken(name, symbol, owner, initialSupply);

        console2.log("Deployed MyToken at:", address(token));
        vm.stopBroadcast();
    }
}
