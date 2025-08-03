// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title SimpleVoting
 * @dev A basic smart contract for a voting application.
 * The address that deploys the contract becomes the chairperson,
 * who is the only one who can add candidates. Anyone can vote, but only once.
 */
contract SimpleVoting {

    // The address of the person who deployed the contract.
    address public chairperson;

    // A mapping to store the vote count for each candidate.
    // The key is the candidate's name (string) and the value is their vote count (uint).
    mapping(string => uint) public votesReceived;

    // A mapping to track if an address has already voted.
    // The key is the voter's address and the value is true/false.
    mapping(address => bool) public hasVoted;

    // A list of all candidate names.
    string[] public candidateList;

    // A helper mapping for efficient checking of valid candidates.
    mapping(string => bool) private isCandidate;

    // Modifier to restrict a function to be callable only by the chairperson.
    modifier onlyChairperson() {
        require(msg.sender == chairperson, "Only the chairperson can perform this action.");
        _;
    }

    /**
     * @dev The constructor sets the `chairperson` to the address that deploys the contract.
     */
    constructor() {
        chairperson = msg.sender;
    }

    /**
     * @dev Adds a new candidate to the election. Can only be called by the chairperson.
     * @param _name The name of the candidate to add.
     */
    function addCandidate(string memory _name) public onlyChairperson {
        require(!isCandidate[_name], "Candidate already exists.");
        candidateList.push(_name);
        isCandidate[_name] = true;
    }

    /**
     * @dev Allows any user to cast a vote for a valid candidate.
     * A user can only vote once.
     * @param _candidateName The name of the candidate to vote for.
     */
    function vote(string memory _candidateName) public {
        require(!hasVoted[msg.sender], "You have already voted.");
        require(isCandidate[_candidateName], "This is not a valid candidate.");

        hasVoted[msg.sender] = true;
        votesReceived[_candidateName]++;
    }
}
