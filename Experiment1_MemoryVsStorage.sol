// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Experiment1_MemoryVsStorage {
    string public storageString = "Initial Storage Value";
    uint256 public storageNumber = 100;
    
    struct Data {
        uint256 value;
        string text;
    }
    
    Data public storageData = Data({value: 10, text: "Original"});
    
    function changeStorageCorrectly() public {
        storageString = "Changed via storage reference";
    }
    
    function changeStorageViaReference() public {
        Data storage localRef = storageData;
        localRef.value = 500;
        localRef.text = "Changed via reference";
    }
    
    function changeStorageIncorrectly() public {
        string memory localCopy = storageString;
        localCopy = "This won't change storage!";
    }
    
    function changeStructIncorrectly() public {
        Data memory localCopy = storageData;
        localCopy.value = 999;
        localCopy.text = "This won't change storage!";
    }
    
    function demonstrateWithNumber() public {
        uint256 localNumber = storageNumber;
        localNumber = 999;
    }
    
    function changeNumberCorrectly() public {
        storageNumber = 200;
    }
}

