// SPDX-Licence-Identifier: MIT

// stable coins have a decimal of 6
// while other volatile coins have a deciaml of 18
// native token can be of type normal erp/erc 20 or nfc erc721 or multi token erc1155

pragma solidity ^0.8.30;

// erc 20 token 
contract TCT20 {
    string public tokenName = "";
    string public symbol = "tct";
    uint256 public immutable DECIMAL;
    address public immutable OWNER;

    constructor(uint256 _decimal, address _owner) {
        DECIMAL = _decimal;
        OWNER = _owner;
    }

    // function name() public view returns (string){}

    // deposit native token
    // withdraw native token
    // transfer native token
    // total supply amount native token
    // allow approval
}
