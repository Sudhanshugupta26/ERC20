// SPDX-License-Identifier: MIT
pragma solidity ^0.8.18;

import {DeployOurToken} from "../script/DeployOurToken.s.sol";
import {Test} from "forge-std/Test.sol";
import {OurToken} from "../src/OurToken.sol";

contract OurTokenTest is Test {
    OurToken public ourToken;
    DeployOurToken public deployer;

    uint256 public constant STARTING_BALANCE = 100 ether;
    uint256 public constant INITIAL_SUPPLY = 1000 ether;

    address bob = makeAddr("bob");
    address alice = makeAddr("alice");

    function setUp() public {
        deployer = new DeployOurToken();
        ourToken = deployer.run();

        // Deployer sends Bob some tokens
        vm.prank(msg.sender);
        ourToken.transfer(bob, STARTING_BALANCE);
    }

    /*//////////////////////////////////////////////////////////////
                            METADATA TESTS
    //////////////////////////////////////////////////////////////*/

    function testTokenName() public {
        assertEq(ourToken.name(), "SGCoin");
    }

    function testTokenSymbol() public {
        assertEq(ourToken.symbol(), "SGC");
    }

    function testTokenDecimals() public {
        assertEq(ourToken.decimals(), 18);
    }

    /*//////////////////////////////////////////////////////////////
                          SUPPLY TESTS
    //////////////////////////////////////////////////////////////*/

    function testTotalSupply() public {
        assertEq(ourToken.totalSupply(), INITIAL_SUPPLY);
    }

    /*//////////////////////////////////////////////////////////////
                          BALANCE TESTS
    //////////////////////////////////////////////////////////////*/

    function testBobBalance() public {
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE);
    }

    function testTransferUpdatesBalances() public {
        uint256 transferAmount = 10 ether;

        vm.prank(bob);
        ourToken.transfer(alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
    }

    function testTransferFailsIfInsufficientBalance() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transfer(alice, STARTING_BALANCE + 1);
    }

    function testTransferToZeroAddressReverts() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.transfer(address(0), 1 ether);
    }

    /*//////////////////////////////////////////////////////////////
                        ALLOWANCE TESTS
    //////////////////////////////////////////////////////////////*/

    function testApproveSetsAllowance() public {
        uint256 allowanceAmount = 1000;

        vm.prank(bob);
        ourToken.approve(alice, allowanceAmount);

        assertEq(ourToken.allowance(bob, alice), allowanceAmount);
    }

    function testTransferFromWorks() public {
        uint256 allowanceAmount = 1000;
        uint256 transferAmount = 500;

        vm.prank(bob);
        ourToken.approve(alice, allowanceAmount);

        vm.prank(alice);
        ourToken.transferFrom(bob, alice, transferAmount);

        assertEq(ourToken.balanceOf(alice), transferAmount);
        assertEq(ourToken.balanceOf(bob), STARTING_BALANCE - transferAmount);
        assertEq(
            ourToken.allowance(bob, alice),
            allowanceAmount - transferAmount
        );
    }

    function testTransferFromFailsWithoutAllowance() public {
        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 1 ether);
    }

    function testTransferFromFailsIfAllowanceTooLow() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(alice);
        vm.expectRevert();
        ourToken.transferFrom(bob, alice, 200);
    }

    function testApproveOverwriteAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(bob);
        ourToken.approve(alice, 500);

        assertEq(ourToken.allowance(bob, alice), 500);
    }

    /*//////////////////////////////////////////////////////////////
                   INCREASE / DECREASE ALLOWANCE
    //////////////////////////////////////////////////////////////*/

    function testIncreaseAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(bob);
        ourToken.increaseAllowance(alice, 200);

        assertEq(ourToken.allowance(bob, alice), 300);
    }

    function testDecreaseAllowance() public {
        vm.prank(bob);
        ourToken.approve(alice, 300);

        vm.prank(bob);
        ourToken.decreaseAllowance(alice, 100);

        assertEq(ourToken.allowance(bob, alice), 200);
    }

    function testDecreaseAllowanceBelowZeroReverts() public {
        vm.prank(bob);
        ourToken.approve(alice, 100);

        vm.prank(bob);
        vm.expectRevert();
        ourToken.decreaseAllowance(alice, 200);
    }

    /*//////////////////////////////////////////////////////////////
                        ZERO ADDRESS TESTS
    //////////////////////////////////////////////////////////////*/

    function testApproveZeroAddressReverts() public {
        vm.prank(bob);
        vm.expectRevert();
        ourToken.approve(address(0), 100);
    }
}
