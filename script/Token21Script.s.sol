// SPDX-License-Identifier:MIT
pragma solidity ^0.8.30;

import {TCT21} from "../src/TCT21.sol";
import {Script} from "forge-std/Script.sol";

contract TCT21Script is Script {
    TCT21 public token;

    function run() external {
        vm.startBroadcast();
        token = new TCT21("TCT21", "T21");

        vm.stopBroadcast();
    }
}
