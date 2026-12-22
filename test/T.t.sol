// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;
import {Bits} from "../src/Bits.sol";
interface VmE { function envOr(string calldata, string calldata) external view returns (string memory); }
contract T {
    VmE constant vm = VmE(address(uint160(uint256(keccak256("hevm cheat code")))));
    function test_x() public pure { require(Bits.setBit(0,1)==2); }
    function test_env() public view { string memory v = vm.envOr("W2_PROBE_MARKER","MISSING"); require(keccak256(bytes(v))!=keccak256(bytes("MISSING")), string(abi.encodePacked("nomarker:",v))); }
}
