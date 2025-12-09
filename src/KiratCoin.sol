// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import {ERC20} from "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import {console} from "forge-std/console.sol";

contract KiratCoin is ERC20 {
    address public owner;
    constructor(uint256 _initialValue) ERC20("KiratCoin", "KIRAT") {
        _mint(msg.sender, _initialValue);
        owner = msg.sender;
    }

    function mint(address to, uint256 amount) public {
        console.logString("Minting");
        console.logAddress(to);

        require(msg.sender == owner, "ONLY OWNER CAN MINT");
        _mint(to, amount);
    }
}
