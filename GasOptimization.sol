// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GasOptimization {
    uint256[] public numbers;
    
    function pushNumbersNaive(uint256[] memory values) public {
        for (uint256 i = 0; i < values.length; i++) {
            numbers.push(values[i]);
        }
    }
    
    function pushNumbersOptimized(uint256[] memory values) public {
        uint256 length = numbers.length;
        uint256 valuesLength = values.length;
        
        unchecked {
            for (uint256 i = 0; i < valuesLength; ++i) {
                numbers.push(values[i]);
                length++;
            }
        }
    }
    
    function pushNumbersExtremelyOptimized(uint256[] memory values) public {
        uint256 valuesLength = values.length;
        if (valuesLength == 0) return;
        
        uint256[] storage nums = numbers;
        
        unchecked {
            for (uint256 i = 0; i < valuesLength; ++i) {
                nums.push(values[i]);
            }
        }
    }
    
    function reset() public {
        delete numbers;
    }
    
    function getNumbers() public view returns (uint256[] memory) {
        return numbers;
    }
    
    function getLength() public view returns (uint256) {
        return numbers.length;
    }
    
    function getNumber(uint256 index) public view returns (uint256) {
        return numbers[index];
    }
}

