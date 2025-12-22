// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

contract EtherWallet {
    address private owner;
    mapping(address => uint256) public balances;

    event Deposit(address indexed sender, uint256 amount);
    event Withdraw(address indexed receiver, uint256 amount);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "ONLY OWNER CAN CALL THIS FUNCTION");
        _;
    }

    // Function to deposit ETH into the contract means you are sending ETH from your wallet to contract.
    function depositETH() public payable {
        require(msg.value > 0, "MUST SEND ETH TO DEPOSIT");
        balances[msg.sender] += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // Function to withdraw ETH from contract means you are sending ETH from contract to your wallet i.e. Externally Owned Account (EOA).
    // address(this) refers to the contract's own address.
    function withdrawETH(uint256 _amount) public onlyOwner {
        require(address(this).balance >= _amount, "CONTRACT BALANCE TOO LOW");
        payable(owner).transfer(_amount);
        emit Withdraw(owner, _amount);
    }

    function trackBalance(address _address) public view returns (uint256) {
        return balances[_address];
    }

    function contractBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
