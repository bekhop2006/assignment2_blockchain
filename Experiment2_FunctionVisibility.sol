// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Experiment2_FunctionVisibility {
    uint256 public publicCounter;
    uint256 private privateCounter;
    uint256 internal internalCounter;
    uint256 public externalCounter;
    
    function publicFunction() public {
        publicCounter++;
        privateFunction();
        internalFunction();
    }
    
    function privateFunction() private {
        privateCounter++;
    }
    
    function callPrivateViaPublic() public {
        privateFunction();
    }
    
    function internalFunction() internal {
        internalCounter++;
    }
    
    function callInternalViaPublic() public {
        internalFunction();
    }
    
    function externalFunction() external {
        externalCounter++;
        this.externalFunction2();
    }
    
    function externalFunction2() external {
        externalCounter += 2;
    }
    
    function demonstrateAllCalls() public {
        publicFunction();
        privateFunction();
        internalFunction();
        this.externalFunction();
    }
    
    function getAllCounters() public view returns (
        uint256 pub,
        uint256 priv,
        uint256 intern,
        uint256 ext
    ) {
        return (publicCounter, privateCounter, internalCounter, externalCounter);
    }
}

contract ChildContract is Experiment2_FunctionVisibility {
    function testInheritance() public {
        publicFunction();
        internalFunction();
        this.externalFunction();
    }
}

