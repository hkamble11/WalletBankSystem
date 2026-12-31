// SPDX-License-Identifier: MIT

pragma solidity ^0.8.26;


interface  IBank {

    function deposit() external payable;

    function getBalance(address _add) external view returns(uint);   

    function withdraw(uint amount) external;
}