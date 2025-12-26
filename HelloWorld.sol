// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract HelloWorld {
    string private _message;
    event MessageChanged(address indexed caller, string oldMessage, string newMessage);
    
    constructor(string memory initialMessage) {
        _message = initialMessage;
        emit MessageChanged(msg.sender, "", initialMessage);
    }
    
    function getMessage() public view returns (string memory) {
        return _message;
    }
    
    function setMessage(string memory newMessage) public {
        string memory oldMessage = _message;
        _message = newMessage;
        emit MessageChanged(msg.sender, oldMessage, newMessage);
    }
    
    function _formatMessage(string memory message) private pure returns (string memory) {
        return string(abi.encodePacked("Hello: ", message));
    }
    
    function setFormattedMessage(string memory message) public {
        string memory formatted = _formatMessage(message);
        string memory oldMessage = _message;
        _message = formatted;
        emit MessageChanged(msg.sender, oldMessage, formatted);
    }
    
    function demonstrateStatePersistence() public {
        setMessage("First transaction");
        setMessage("Second transaction");
    }
}

