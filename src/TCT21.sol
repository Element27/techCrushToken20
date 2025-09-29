// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

// contract TCT21 is ERC20("TechCrush20", "TCT20") {
//   string public _name;
//   string public _symbol;
//   uint8 public _decimal;
// }

contract TCT21 is ERC20 {
    string public tokenName;
    string public tokenSymbol;
    uint8 public tokenDecimal;
    uint256 public tokenAmountToMint;

    constructor(
        string memory __name,
        string memory __symbol
    ) ERC20(__name, __symbol) {
        tokenName = __name;
        tokenSymbol = __symbol;
        tokenDecimal = 18;
        tokenAmountToMint = 50 ether;

        _mint(msg.sender, tokenAmountToMint);
    }

    function getTotalSupply() public view returns (uint256) {
        return totalSupply();
    }
}
