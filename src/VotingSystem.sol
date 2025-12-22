// SPDX-License-Identifier: MIT
pragma solidity ^0.8.13;

contract VotingSystem {
    address private admin;
    uint public candidateCount;

    event CandidateAdded(uint id, string name);
    event VoteCasted(address voter, uint candidateId);

    struct Candidate {
        uint candidateId;
        string candidateName;
        uint voteCount;
    }

    mapping(uint => Candidate) public candidates;
    mapping(address => bool) public hasVoted;

    constructor() {
        admin = msg.sender;
    }

    modifier onlyAdmin() {
        require(msg.sender == admin, "ONLY ADMIN CAN CALL THIS FUNCTION");
        _;
    }

    function addNewCandidate(string memory _name) public onlyAdmin {
        uint newCandidateId = candidateCount;
        candidates[newCandidateId] = Candidate(newCandidateId, _name, 0);
        unchecked {
            candidateCount++;
        }
        emit CandidateAdded(newCandidateId, _name);
    }

    function vote(uint _candidateId) public {
        require(!hasVoted[msg.sender], "Already Voted");
        require(_candidateId < candidateCount, "Invalid candidate");
        unchecked {
            candidates[_candidateId].voteCount++;
        }
        hasVoted[msg.sender] = true;
        emit VoteCasted(msg.sender, _candidateId);
    }

    function getVotes(uint _candidateId) public view returns (uint) {
        require(_candidateId < candidateCount, "Invalid candidate");
        return candidates[_candidateId].voteCount;
    }
}
