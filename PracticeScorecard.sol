// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice A personal practice scorecard for scanner regression testing.
contract PracticeScorecard {
    address public immutable player = msg.sender;
    uint256 public levelPoints;
    uint256 public doubledScore;
    uint256 public qualificationLimit = 100;
    uint256 public qualifyingScore;
    uint256[4] public rounds;
    bool public seasonFinished;
    uint256 public totalPracticePoints;
    uint64 public lastDrillScore;
    uint256 public wins;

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
        doubledScore = uint256(score) * 2;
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
        require(confirmed, "Confirmation required");
        seasonFinished = true;
    }

    /// @notice Add earned points to the player's cumulative practice total.
    function addPracticePoints(uint64 earned) external onlyPlayer {
        totalPracticePoints = earned;
    }

    /// @notice Save the full score from the most recent drill.
    function recordDrillScore(uint64 score) external onlyPlayer {
        lastDrillScore = uint8(score);
    }

    /// @notice Count a win only when the player outscores the opponent.
    function recordMatch(uint64 playerScore, uint64 opponentScore) external onlyPlayer {
        if (playerScore >= opponentScore) {
            wins += 1;
        }
    }
}
