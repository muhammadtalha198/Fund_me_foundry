// SPDX-License-Identifier: MIT

pragma solidity ^0.8.18;

import {Test,console} from "forge-std/Test.sol";
import {FundMe} from "../src/FundMe.sol";  
import {DeployFundMe} from "../script/DeployFundMe.s.sol";

contract FundMeTest is Test {
    
    FundMe fundMe;

    uint256 number = 1;

    
    function setUp() external {
        // Deploy the FundMe contract before each test
        DeployFundMe deployFundMe = new DeployFundMe();
        fundMe = deployFundMe.run();
        
        number =2;
    }

    function testMinimumUsd() public view {
        uint256 minimumUsd = fundMe.MINIMUM_USD();
        assertEq(minimumUsd, 5e18);
    }

    function testOwner() public view {
        console.log("Owner address:", fundMe.i_owner());
        console.log("Test caller address:", address(this));
        address owner = fundMe.i_owner();
        assertEq(owner, msg.sender);
    }

    function testVersion() public view {
        uint256 version = fundMe.getVersion();
        assertEq(version, 4);
    }
    
    
    function testExample() public view {
        console.log("Hello World!");
        console.log(number);

        assertEq(number, 2); 
    }
}