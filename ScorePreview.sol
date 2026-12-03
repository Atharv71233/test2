// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract ScorePreview {
    function pointsEarned(uint64 completed, uint64 total) external pure returns (uint256) {
        require(total > 0 && completed <= total);
        return uint256(completed) * 100 / total;
    }

    function levelMultiplier(uint8 level) external pure returns (uint256) {
        return uint256(2) ** level;
    }

    function scoresMatch(uint64 actual, uint64 expected) external pure returns (bool) {
        return actual == expected;
    }

    function isPositiveScore(uint64 score) external pure returns (bool) {
        return score > 0;
    }

    function scoreWithBonus(uint64 base, uint64 bonus) external pure returns (uint256) {
        return uint256(base) + bonus;
    }

    function bestOfPair(uint64 first, uint64 second) external pure returns (uint64) {
        return first >= second ? first : second;
    }
}
