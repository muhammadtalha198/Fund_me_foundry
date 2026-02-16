// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test,console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";   

contract FundMeTest is Test {

    uint256 number = 1;

    
    function setUp() external {
        // Deploy the FundMe contract before each test
        // FundMe fundMe = new FundMe();
        number =2;
    }
    
    
    function testExample() public view {
        console.log("Hello World!");
        console.log(number);

        assertEq(number, 2);
        
    }
}