// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/EtherWallet.sol";

contract EtherWalletTest is Test {
    EtherWallet wallet;
    address owner;
    address user1;
    address user2;

    function setUp() public {
        owner = address(0x1);
        user1 = address(0x2);
        user2 = address(0x3);

        // Give some ETH to addresses for testing
        vm.deal(owner, 10 ether);
        vm.deal(user1, 5 ether);
        vm.deal(user2, 5 ether);

        // Deploy wallet as owner
        vm.prank(owner);
        wallet = new EtherWallet();
    }

    /*///////////////////////////////////////////////////////////////
                             DEPOSIT TESTS
    //////////////////////////////////////////////////////////////*/

    function testDepositETH() public {
        uint256 depositAmount = 1 ether;

        // user1 deposits ETH
        vm.prank(user1);
        wallet.depositETH{value: depositAmount}();

        // Check individual balance
        assertEq(wallet.trackBalance(user1), depositAmount);

        // Check contract balance
        assertEq(wallet.contractBalance(), depositAmount);
    }

    function testMultipleDeposits() public {
        uint256 deposit1 = 1 ether;
        uint256 deposit2 = 2 ether;

        vm.prank(user1);
        wallet.depositETH{value: deposit1}();

        vm.prank(user1);
        wallet.depositETH{value: deposit2}();

        // Total deposited by user1
        assertEq(wallet.trackBalance(user1), deposit1 + deposit2);

        // Contract balance
        assertEq(wallet.contractBalance(), deposit1 + deposit2);
    }

    /*///////////////////////////////////////////////////////////////
                            WITHDRAW TESTS
    //////////////////////////////////////////////////////////////*/

    function testNonOwnerCannotWithdraw() public {
        uint256 depositAmount = 1 ether;

        // user1 deposits
        vm.prank(user1);
        wallet.depositETH{value: depositAmount}();

        // user2 tries to withdraw, should revert
        vm.prank(user2);
        vm.expectRevert("ONLY OWNER CAN CALL THIS FUNCTION");
        wallet.withdrawETH(0.5 ether);
    }

    function testWithdrawMoreThanContractBalance() public {
        uint256 depositAmount = 1 ether;

        // user1 deposits
        vm.prank(user1);
        wallet.depositETH{value: depositAmount}();

        // owner tries to withdraw more than contract has
        vm.prank(owner);
        vm.expectRevert("CONTRACT BALANCE TOO LOW");
        wallet.withdrawETH(2 ether);
    }

    /*///////////////////////////////////////////////////////////////
                             EDGE CASES
    //////////////////////////////////////////////////////////////*/

    function testCannotDepositZero() public {
        vm.prank(user1);
        vm.expectRevert("MUST SEND ETH TO DEPOSIT");
        wallet.depositETH{value: 0}();
    }
}
