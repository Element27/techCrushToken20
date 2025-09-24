// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;

import {ERC20} from "../lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol";

// contract TCT21 is ERC20("TechCrush20", "TCT20") {
//   string public _name;
//   string public _symbol;
//   uint8 public _decimal;
// }

contract TCT21 is ERC20 {
    string public token_name;
    string public token_symbol;
    uint8 public token_decimal;
    uint256 public token_amount_to_mint;

    constructor(
        string memory __name,
        string memory __symbol
    ) ERC20(__name, __symbol) {
        token_name = __name;
        token_symbol = __symbol;
        token_decimal = 18;
        token_amount_to_mint = 50 ether;

        _mint(msg.sender, token_amount_to_mint);
    }
}
