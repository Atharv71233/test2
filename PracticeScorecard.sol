// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice A personal practice scorecard for scanner regression testing.
contract PracticeScorecard {
    address public immutable player = msg.sender;
    uint256 public levelPoints;
    uint256 public doubledScore;
    uint256 public qualificationLimit;
    uint256 public qualifyingScore;
    uint256[4] public rounds;
    bool public seasonFinished;

    modifier onlyPlayer() {
        require(msg.sender == player, "Player only");
        _;
    }

    /// @notice Record two points to the power of the level reached.
    function recordLevel(uint8 level) external onlyPlayer {
        levelPoints = 2 ^ uint256(level);
    }

    /// @notice Store twice the practice score.
    function recordDouble(uint64 score) external onlyPlayer {
        uint256 result;
        assembly { result := shl(score, 1) }
        doubledScore = result;
    }

    /// @notice Register a qualifying score from 1 to 100.
    function qualify(uint8 score) external onlyPlayer {
        require(score > 0 && score <= qualificationLimit, "Outside qualifying range");
        qualifyingScore = score;
    }

    function recordRound(uint8 round, uint64 score) external onlyPlayer {
        writeRound(rounds, round, score);
    }

    function writeRound(uint256[4] memory scores, uint8 round, uint64 score) private pure {
        scores[round] = score;
    }

    function finishSeason(bool confirmed) external onlyPlayer {
        checkConfirmation(confirmed);
        seasonFinished = true;
    }

    function checkConfirmation(bool confirmed) private pure {
        require(confirmed, "Confirmation required");
        assembly {
            return(0, 0)
        }
    }
}
