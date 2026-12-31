
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.26;


import "./IBank.sol";

contract BankManager {
    // -- 

    IBank public bank;

    // --
    constructor (address contract_address) { bank = IBank(contract_address); }
    
    // -- fucnctions 
    
    // --  = = = deposit throught the Bank manager ---- - - - - - - - -

    function deposit(address) external payable {
        bank.deposit{value: msg.value};
    }

    function checkBalance() external view returns(uint){
       return bank.getBalance(msg.sender);
    }

    function withdraw(uint amount) external returns(uint remaining_balance){
        bank.withdraw(amount);

        remaining_balance = bank.getBalance(msg.sender);
    }
    
}