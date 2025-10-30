// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title NexaChain Project Contract
 * @dev A simple project management smart contract for decentralized collaboration.
 */
contract Project {
    // State variables
    address public owner;
    string public projectName;
    uint256 public totalContributors;
    uint256 public totalFunds;

    mapping(address => uint256) public contributions;

    // Events
    event ContributionReceived(address indexed contributor, uint256 amount);
    event FundsWithdrawn(address indexed owner, uint256 amount);
    event OwnershipTransferred(address indexed oldOwner, address indexed newOwner);

    // Constructor (no input required)
    constructor() {
        owner = msg.sender;
        projectName = "NexaChain"; // Default project name
    }

    // Modifier to restrict access
    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can perform this action");
        _;
    }

    /**
     * @dev Allows users to contribute funds to the project.
     */
    function contribute() external payable {
        require(msg.value > 0, "Must send ETH to contribute");

        if (contributions[msg.sender] == 0) {
            totalContributors++;
        }

        contributions[msg.sender] += msg.value;
        totalFunds += msg.value;

        emit ContributionReceived(msg.sender, msg.value);
    }

    /**
     * @dev Allows the owner to withdraw all project funds.
     */
    function withdrawFunds() external onlyOwner {
        require(totalFunds > 0, "No funds to withdraw");

        uint256 amount = totalFunds;
        totalFunds = 0;

        payable(owner).transfer(amount);
        emit FundsWithdrawn(owner, amount);
    }

    /**
     * @dev Transfers ownership to a new address.
     */
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Invalid address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }
}

