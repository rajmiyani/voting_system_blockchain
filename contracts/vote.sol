// SPDX-License-Identifier: MIT
pragma solidity ^0.8.15;

contract SimpleConsensus {
    mapping(address => bool) public hasVoted;
    mapping(string => uint) public votes;

    string[] public options = ["Yes", "No"];
    uint public totalVoters;
    string public finalDecision;

    // constructor(uint _totalVoters) {
    //     totalVoters = _totalVoters;
    // }

    function vote(string memory choice) public {
        require(!hasVoted[msg.sender], "Already voted");
        require(keccak256(bytes(choice)) == keccak256("Yes") || keccak256(bytes(choice)) == keccak256("No"), "Invalid choice");

        hasVoted[msg.sender] = true;
        votes[choice]++;

        // Check if all voters have voted
        if (votes["Yes"] + votes["No"] == totalVoters) {
            if (votes["Yes"] > votes["No"]) {
                finalDecision = "Yes";
            } else {
                finalDecision = "No";
            }
        }
    }

    function getVotes() public view returns (uint yesVotes, uint noVotes) {
        return (votes["Yes"], votes["No"]);
    }
}
