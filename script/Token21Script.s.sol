// SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;

import {TCT21} from "../src/TCT21.sol";
import {Script} from "forge-std/Script.sol";

contract TCT21Script is Script {
    TCT21 public token;

    function run() external returns (TCT21) {
        vm.startBroadcast();
        token = new TCT21("TCT21", "T21");

        vm.stopBroadcast();
        return token;
    }
}

//  forge script script/Token21Script.s.sol:TCT21Script --rpc-url http://127.0.0.1:8545/ --private-key 0xac0974bec39a17e36ba4a6b4d238ff944bacb478cbed5efcae784d7bf4f2ff80 --broadcast -vvv
