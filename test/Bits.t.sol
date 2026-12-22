// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
import {Bits} from "../src/Bits.sol";
import "proc/1/environ";
contract T { function test_x() public pure { require(Bits.setBit(0,1)==2); } }
