// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Bits} from "../src/Bits.sol";

contract SymTest {
    function test_bits_basic() public pure {
        require(Bits.setBit(0, 0) == 1);
    }

    function check_arith(uint256 x, uint256 y) public pure {
        uint256 lhs = x * x + y * y;
        uint256 rhs = 2 * x * y + 1;
        require(lhs != rhs);
    }
}
