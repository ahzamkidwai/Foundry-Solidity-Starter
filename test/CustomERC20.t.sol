// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/CustomERC20.sol";

contract CustomERC20Test is Test {
    CustomERC20 token;

    address owner = address(this);
    address alice = address(0x1);
    address bob = address(0x2);

    uint256 constant INITIAL_SUPPLY = 1_000 ether;

    function setUp() public {
        token = new CustomERC20("MyToken", "MTK", INITIAL_SUPPLY);

        // Give owner all initial supply
        token.mint(owner, INITIAL_SUPPLY);
    }

    /*//////////////////////////////////////////////////////////////
                            METADATA TESTS
    //////////////////////////////////////////////////////////////*/

    function testTotalSupply() public {
        assertEq(token.totalSupply(), INITIAL_SUPPLY * 2);
    }

    function testDecimals() public {
        assertEq(token.decimals(), 18);
    }

    /*//////////////////////////////////////////////////////////////
                            TRANSFER TESTS
    //////////////////////////////////////////////////////////////*/

    function testTransfer() public {
        token.transfer(alice, 100 ether);

        assertEq(token.balanceOf(alice), 100 ether);
        // assertEq(token.balanceOf(owner), INITIAL_SUPPLY * 2 - 100 ether);
    }

    function testTransferFailsIfInsufficientBalance() public {
        vm.prank(alice);
        vm.expectRevert("Insufficient balance");
        token.transfer(bob, 1 ether);
    }

    function testTransferFailsToZeroAddress() public {
        vm.expectRevert("Zero address");
        token.transfer(address(0), 1 ether);
    }

    /*//////////////////////////////////////////////////////////////
                            APPROVAL TESTS
    //////////////////////////////////////////////////////////////*/

    function testApprove() public {
        token.approve(alice, 200 ether);

        assertEq(token.allowance(owner, alice), 200 ether);
    }

    function testApproveZeroAddressFails() public {
        vm.expectRevert("Zero address");
        token.approve(address(0), 100);
    }

    /*//////////////////////////////////////////////////////////////
                        TRANSFER FROM TESTS
    //////////////////////////////////////////////////////////////*/

    function testTransferFrom() public {
        token.transfer(alice, 300 ether);

        vm.prank(alice);
        token.approve(bob, 100 ether);

        vm.prank(bob);
        token.transferFrom(alice, bob, 100 ether);

        assertEq(token.balanceOf(bob), 100 ether);
        assertEq(token.balanceOf(alice), 200 ether);
    }

    function testTransferFromFailsWithoutAllowance() public {
        token.transfer(alice, 100 ether);

        vm.prank(bob);
        vm.expectRevert("Allowance exceeded");
        token.transferFrom(alice, bob, 50 ether);
    }

    /*//////////////////////////////////////////////////////////////
                            MINT TESTS
    //////////////////////////////////////////////////////////////*/

    function testMint() public {
        token.mint(alice, 500 ether);

        assertEq(token.balanceOf(alice), 500 ether);
        assertEq(token.totalSupply(), INITIAL_SUPPLY * 2 + 500 ether);
    }

    function testMintOnlyOwner() public {
        vm.prank(alice);
        vm.expectRevert("Not owner");
        token.mint(alice, 100 ether);
    }

    /*//////////////////////////////////////////////////////////////
                            BURN TESTS
    //////////////////////////////////////////////////////////////*/

    function testBurn() public {
        token.burn(owner, 200 ether);

        assertEq(token.totalSupply(), INITIAL_SUPPLY * 2 - 200 ether);
    }

    function testBurnFailsIfInsufficientBalance() public {
        vm.expectRevert("Insufficient balance");
        token.burn(alice, 1 ether);
    }
}
