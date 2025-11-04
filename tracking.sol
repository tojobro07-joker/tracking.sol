// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/**
 * @title PresenceTracker
 * @dev A simple contract that records presence (attendance) with timestamps.
 * Anyone can mark their presence, and it is stored immutably on-chain.
 */
contract PresenceTracker {

    // Struct to store each record
    struct PresenceRecord {
        address user;
        uint256 timestamp;
    }

    // Array to hold all presence records
    PresenceRecord[] public records;

    // Event emitted whenever someone records their presence
    event PresenceMarked(address indexed user, uint256 timestamp);

    /**
     * @dev Function to mark presence.
     * No input needed — the sender's address and current timestamp are recorded.
     */
    function markPresence() external {
        PresenceRecord memory newRecord = PresenceRecord({
            user: msg.sender,
            timestamp: block.timestamp
        });

        records.push(newRecord);

        emit PresenceMarked(msg.sender, block.timestamp);
    }

    /**
     * @dev Returns the total number of presence records stored.
     */
    function getTotalRecords() external view returns (uint256) {
        return records.length;
    }
}
