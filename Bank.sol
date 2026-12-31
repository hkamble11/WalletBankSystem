// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;

contract Bank {

    // State Variable 

    // ---- Mapping ----- 
    mapping(address => uint) public balances;

    // Function 
    function  deposit() external payable {
        require(msg.value > 0, "Amount greater than zero needed");

        balances[msg.sender] += msg.value;
    }

    function getBalance(address _Add) external view returns(uint){
        return balances[_Add];
    }

    function withdraw(uint amount) external {
        // Check 
        require(amount > 0, "Amount greate then zero needed");
        require(balances[msg.sender] >= amount, "Insufficient balance");
        // Effect 
        balances[msg.sender] -= amount;
        // Interaction 

        (bool success,) = payable(msg.sender).call{value: amount}("");
        require(success, "Insufficient balance");
    }
}