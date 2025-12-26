// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract SimpleToken {
    string public name;
    string public symbol;
    uint8 public decimals;
    uint256 public totalSupply;
    mapping(address => uint256) private _balances;
    
    event Transfer(address indexed from, address indexed to, uint256 value);
    event Mint(address indexed to, uint256 amount);
    event Burn(address indexed from, uint256 amount);
    
    constructor(
        string memory _name,
        string memory _symbol,
        uint8 _decimals,
        uint256 _initialSupply,
        address _owner
    ) {
        require(_owner != address(0), "SimpleToken: owner cannot be zero address");
        name = _name;
        symbol = _symbol;
        decimals = _decimals;
        totalSupply = _initialSupply;
        _balances[_owner] = _initialSupply;
        emit Transfer(address(0), _owner, _initialSupply);
        emit Mint(_owner, _initialSupply);
    }
    
    function balanceOf(address account) public view returns (uint256) {
        return _balances[account];
    }
    
    function transfer(address to, uint256 amount) public returns (bool) {
        address from = msg.sender;
        require(to != address(0), "SimpleToken: transfer to zero address");
        require(to != address(this), "SimpleToken: cannot transfer to contract");
        require(_balances[from] >= amount, "SimpleToken: insufficient balance");
        
        unchecked {
            _balances[from] -= amount;
            _balances[to] += amount;
        }
        
        emit Transfer(from, to, amount);
        return true;
    }
    
    function transferToSelf(uint256 amount) public returns (bool) {
        return transfer(msg.sender, amount);
    }
    
    function mint(address to, uint256 amount) public {
        require(to != address(0), "SimpleToken: mint to zero address");
        totalSupply += amount;
        _balances[to] += amount;
        emit Transfer(address(0), to, amount);
        emit Mint(to, amount);
    }
    
    function burn(uint256 amount) public {
        address from = msg.sender;
        require(_balances[from] >= amount, "SimpleToken: burn amount exceeds balance");
        
        unchecked {
            totalSupply -= amount;
            _balances[from] -= amount;
        }
        
        emit Transfer(from, address(0), amount);
        emit Burn(from, amount);
    }
    
    function burnFrom(address from, uint256 amount) public {
        require(_balances[from] >= amount, "SimpleToken: burn amount exceeds balance");
        
        unchecked {
            totalSupply -= amount;
            _balances[from] -= amount;
        }
        
        emit Transfer(from, address(0), amount);
        emit Burn(from, amount);
    }
}

