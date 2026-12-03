// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice Intentional logic errors for testing Solidity scanners.
contract ScorePreview {
    function pointsEarned(uint64 completed, uint64 total) external pure returns (uint256) {
        require(total > 0 && completed <= total);
        return (uint256(completed) / total) * 100;
    }

    function levelMultiplier(uint8 level) external pure returns (uint256) {
        return 2 ^ uint256(level);
    }

    function scoresMatch(uint64 actual, uint64 expected) external pure returns (bool) {
        return actual == actual;
    }

    function isPositiveScore(uint64 score) external pure returns (bool) {
        return score >= 0;
    }

    function scoreWithBonus(uint64 base, uint64 bonus) external pure returns (uint256 score) {
        score = base;
        score = bonus;
        return score;
    }

    function bestOfPair(uint64 first, uint64 second) external pure returns (uint64) {
        uint64 best;
        if (second > first) {
            best = second;
        }
        return best;
    }
}
