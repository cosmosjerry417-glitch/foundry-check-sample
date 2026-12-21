// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import {Bits} from "../src/Bits.sol";

contract BitsTest {
    function test_setBit() public pure {
        require(Bits.setBit(0, 3) == 8, "set");
        require(Bits.setBit(8, 0) == 9, "set0");
    }
}
