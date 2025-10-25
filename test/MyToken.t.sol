// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import {MyToken} from "../src/MyToken.sol";

contract MyTokenTest is Test {
    MyToken token;
    address owner = address(0xBEEF);

    function setUp() public {
        token = new MyToken(
            "FoidGroyper65FagTalk",
            "FG65FT",
            owner,
            65_656_565 ether
        );
    }

    function test_TotalSupplyAndOwnerBalance() public {
        assertEq(token.totalSupply(), 65_656_565 ether);
        assertEq(token.balanceOf(owner), 65_656_565 ether);
    }

    function test_Metadata() public {
        assertEq(token.name(), "FoidGroyper65FagTalk");
        assertEq(token.symbol(), "FG65FT");
        assertEq(token.decimals(), 18);
    }
}