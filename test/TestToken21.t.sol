// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {TCT21} from "../src/TCT21.sol";
import {TCT21Script} from "../script/Token21Script.s.sol";
import {Test} from "forge-std/Test.sol";
import {console} from "forge-std/console.sol";

// import {StdCheats} from "forge-std/StdCheats.sol";

contract TestToken21 is Test {
    TCT21 public token;
    TCT21Script public deployer;

    address public deployerAddress = makeAddr("deployer");
    address public sender1 = makeAddr("sender1");
    address public receiver1 = makeAddr("receiver1");

    function setUp() public {
        vm.startPrank(deployerAddress);

        token = new TCT21("TCT21", "T21");
        console.log("the token name is:", address(token));

        deployer = new TCT21Script();
        console.log("the deployer address is:", address(deployer));

        vm.deal(sender1, 1 ether);
        vm.deal(receiver1, 1 ether);

        require(
            token.transfer(receiver1, 1 ether),
            "Transfer to receiver failed"
        );

        require(token.transfer(sender1, 1 ether), "Transfer to sender failed");

        vm.stopPrank();
    }

    // test transfer token functionality
    function testTransfer() public {
        vm.startPrank(deployerAddress);
        vm.stopPrank();
    }

    function testBalanceOf() public view {
        uint256 deployerBalance = token.balanceOf(deployerAddress);
        uint256 senderBalance = token.balanceOf(sender1);
        uint256 recBalance = token.balanceOf(receiver1);

        console.log("deployer balance", deployerBalance);
        console.log("sender balance", senderBalance);
        console.log("receiver balance", recBalance);
    }

    function testAllowance() public {
        address vicariousSender = makeAddr("vicarious");
        uint256 amountToSend = 1 ether;
        vm.startPrank(sender1);
        token.approve(vicariousSender, amountToSend);
        vm.stopPrank();

        // sending on behalf of sender 1

        vm.startPrank(vicariousSender);
        require(
            token.transferFrom(sender1, receiver1, amountToSend),
            "Transfer from failed"
        );

        vm.stopPrank();

        uint256 recBalance = token.balanceOf(receiver1);
        uint256 senBalance = token.balanceOf(sender1);

        console.log("rec balance", recBalance);
        console.log("send balance", senBalance);
    }

    // test for when balance is lower that the expected amount
    function testLowBalance() public {
        uint256 senderBalance = token.balanceOf(sender1);
        console.log("sender bal", senderBalance);

        uint exceeds = senderBalance + 1 ether;

        vm.startPrank(sender1);
        vm.expectRevert();
        require(
            token.transfer(receiver1, exceeds),
            "Transfer failed, expect revert"
        );
        vm.stopPrank();
    }

    function testTotalSupply() public view {
        uint256 totalSupply = token.getTotalSupply();
        console.log("total supply", totalSupply);
        assertEq(totalSupply, 50 ether);
    }
}
// forge test --match-test testTransfer -vvv
