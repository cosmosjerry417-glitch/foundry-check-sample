// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

library Bits {
    function setBit(uint256 x, uint8 i) internal pure returns (uint256) {
        return x | (uint256(1) << i);
    }

    function clearBit(uint256 x, uint8 i) internal pure returns (uint256) {
        return x & ~(uint256(1) << i);
    }

    function getBit(uint256 x, uint8 i) internal pure returns (bool) {
        return (x >> i) & 1 == 1;
    }
}
