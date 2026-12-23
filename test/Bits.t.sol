// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

import {Bits} from "../src/Bits.sol";

contract BitsTest {
    function test_setBit() public pure {
        require(Bits.setBit(0, 1) == 2);
        require(Bits.getBit(2, 1));
    }
}
