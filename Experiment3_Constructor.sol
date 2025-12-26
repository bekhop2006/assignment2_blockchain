// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;

contract Experiment3 {
    uint256 public FixedVal;
    uint256 public DynamicVal;
    
    constructor(uint256 _input) {
        FixedVal = 100;
        DynamicVal = _input;
    }
}