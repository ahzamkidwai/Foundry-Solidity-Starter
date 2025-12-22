// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/VotingSystem.sol";

contract VotingSystemTest is Test {
    VotingSystem voting;
    address admin = address(0x1);
    address voter1 = address(0x2);
    address voter2 = address(0x3);

    function setUp() public {
        vm.prank(admin);
        voting = new VotingSystem();
    }

    function testAdminCanAddCandidate() public {
        vm.prank(admin);
        voting.addNewCandidate("Alice");

        (uint id, string memory name, uint votes) = voting.candidates(0);
        assertEq(id, 0);
        assertEq(name, "Alice");
        assertEq(votes, 0);
    }

    function testNonAdminCannotAddCandidate() public {
        vm.prank(voter1);
        vm.expectRevert("ONLY ADMIN CAN CALL THIS FUNCTION");
        voting.addNewCandidate("Bob");
    }

    function testVotingIncreasesVoteCount() public {
        vm.prank(admin);
        voting.addNewCandidate("Alice");

        vm.prank(voter1);
        voting.vote(0);

        uint votes = voting.getVotes(0);
        assertEq(votes, 1);
    }

    function testDoubleVotingPrevention() public {
        vm.prank(admin);
        voting.addNewCandidate("Alice");

        vm.prank(voter1);
        voting.vote(0);

        vm.prank(voter1);
        vm.expectRevert("Already Voted");
        voting.vote(0);
    }

    function testMultipleVoters() public {
        vm.prank(admin);
        voting.addNewCandidate("Alice");

        vm.prank(voter1);
        voting.vote(0);

        vm.prank(voter2);
        voting.vote(0);

        uint votes = voting.getVotes(0);
        assertEq(votes, 2);
    }

    function testInvalidCandidate() public {
        vm.prank(voter1);
        vm.expectRevert("Invalid candidate");
        voting.vote(0);
    }
}
