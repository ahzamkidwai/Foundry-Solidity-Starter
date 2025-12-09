// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/KiratCoin.sol";

contract TestKiratCoin is Test {
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Approval(address indexed from, address indexed to, uint256 value);

    KiratCoin c;

    function setUp() public {
        c = new KiratCoin(0);
    }

    function testSimple() public {
        assertEq(uint(2), uint(2), "ok");
    }

    function testMint() public {
        uint256 initialBalance = c.balanceOf(address(this));
        c.mint(address(this), 100);
        assertEq(c.balanceOf(address(this)), initialBalance + 100, "ok");
    }

    function testTransfer() public {
        uint256 myCurrentBalance = c.balanceOf(address(this));
        c.mint(address(this), 100);
        uint256 userCurrentBalance = c.balanceOf(
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f
        );
        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 50);

        assertEq(c.balanceOf(address(this)), myCurrentBalance + 100 - 50);
        assertEq(
            c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f),
            userCurrentBalance + 50
        );
    }

    function testApprovals() public {
        c.mint(address(this), 100);
        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 10);

        assertEq(
            c.allowance(
                address(this),
                0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f
            ),
            10
        );
        assertEq(
            c.allowance(
                0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
                address(this)
            ),
            0
        );

        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        c.transferFrom(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            5
        );

        assertEq(c.balanceOf(address(this)), 95, "ok");
        assertEq(
            c.balanceOf(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f),
            5,
            "ok"
        );
        assertEq(
            c.allowance(
                address(this),
                0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f
            ),
            5
        );
    }

    function test_RevertFailApprovals() public {
        c.mint(address(this), 100);
        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 10);

        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        vm.expectRevert();
        c.transferFrom(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            20
        );
    }

    function testTransferEmit() public {
        c.mint(address(this), 100);

        // These two following lines are compulsory to test emitted events
        vm.expectEmit(true, true, false, true);
        emit Transfer(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            10
        );
        // The above line sets up the expectation for the event

        c.transfer(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 10);
    }

    function testExpectEmitApprove() public {
        c.mint(address(this), 100);

        vm.expectEmit(true, true, false, true);
        emit Approval(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            30
        );

        c.approve(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f, 30);
        vm.prank(0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f);
        c.transferFrom(
            address(this),
            0x587EFaEe4f308aB2795ca35A27Dff8c1dfAF9e3f,
            10
        );
    }
}
