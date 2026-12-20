// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
library Bits { function setBit(uint256 x, uint8 i) internal pure returns (uint256) { return x | (uint256(1) << i); } }
