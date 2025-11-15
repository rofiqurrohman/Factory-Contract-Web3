// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.30;

import {Test, console} from "forge-std/Test.sol";
import {Factory} from "../src/Factory.sol";
import {Token} from "../src/Token.sol";

contract FactoryTest is Test {
    Factory factory;

    function setUp() public {
        factory = new Factory();
    }

    function testCreateToken() public {
        string memory name = "TokenRofiq";
        string memory symbol = "RFQ";

        address tokenAddress = factory.createToken(name, symbol);
        Token token = Token(tokenAddress);

        console.log("Token Address:", tokenAddress);
        console.log("Token Name:", token.name());
        console.log("Token Symbol:", token.symbol());

        // assertEq(token.name(), name);
        // assertEq(token.symbol(), symbol);
    }
}
