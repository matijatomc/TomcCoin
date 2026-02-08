// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract TomcCoin {

    string public name = "TomcCoin";
    string public symbol = "TMC";
    uint8 public decimals = 18;

    address public owner;

    uint256 public totalSupply;

    mapping(address => uint256) private balances;

    event Transfer(address indexed from, address indexed to, uint256 value);
    event Mint(address indexed to, uint256 value);
    event Burn(address indexed from, uint256 value);

    modifier onlyOwner() {
        require(msg.sender == owner, "Samo vlasnik moze pokrenuti ovu funkciju");
        _;
    }

    constructor(uint256 initialSupply) {
        owner = msg.sender;
        totalSupply = initialSupply;
        balances[owner] = initialSupply;
    }

    function balanceOf(address account) public view returns (uint256) {
        return balances[account];
    }

    function transfer(address to, uint256 amount) public returns (bool) {
        require(balances[msg.sender] >= amount, "Nemate dovoljno tokena");

        balances[msg.sender] -= amount;
        balances[to] += amount;

        emit Transfer(msg.sender, to, amount);
        return true;
    }

    function mint(address to, uint256 amount) public onlyOwner {
        totalSupply += amount;
        balances[to] += amount;

        emit Mint(to, amount);
    }

    function burn(uint256 amount) public onlyOwner {
        require(balances[owner] >= amount, "Nema dovoljno tokena za spaljivanje");

        balances[owner] -= amount;
        totalSupply -= amount;

        emit Burn(owner, amount);
    }
}
