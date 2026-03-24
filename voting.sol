// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Voting {

    // Store candidate vote counts
    mapping(bytes32 => uint256) public votesReceived;
    
    // List of candidates
    bytes32[] public candidateList;

    // Constructor — pass candidate names when deploying
    constructor(bytes32[] memory candidateNames) {
        candidateList = candidateNames;
    }

    // Vote for a candidate
    function voteForCandidate(bytes32 candidate) public {
        require(validCandidate(candidate), "Invalid candidate");
        votesReceived[candidate] += 1;
    }

    // Get total votes for a candidate
    function totalVotesFor(bytes32 candidate) public view returns (uint256) {
        require(validCandidate(candidate), "Invalid candidate");
        return votesReceived[candidate];
    }

    // Check if candidate exists
    function validCandidate(bytes32 candidate) internal view returns (bool) {
        for (uint i = 0; i < candidateList.length; i++) {
            if (candidateList[i] == candidate) return true;
        }
        return false;
    }

    // Generate hash — this is what your notes call "hashing value"
    function getHash(string memory input) public pure returns (bytes32) {
        return keccak256(abi.encodePacked(input));
    }
}