// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

/// @notice Very small escrow skeleton for a P2P art exchange prototype.
contract Escrow {
    address public buyer;
    address public seller;
    address public arbiter;
    uint public amount;
    bool public funded;

    constructor(address _seller, address _arbiter) {
        seller = _seller;
        arbiter = _arbiter;
    }

    function fund() external payable {
        require(!funded, "Already funded");
        buyer = msg.sender;
        amount = msg.value;
        funded = true;
    }

    function release() external {
        require(msg.sender == buyer || msg.sender == arbiter, "Not authorized");
        payable(seller).transfer(amount);
        _reset();
    }

    function refund() external {
        require(msg.sender == seller || msg.sender == arbiter, "Not authorized");
        payable(buyer).transfer(amount);
        _reset();
    }

    function _reset() internal {
        amount = 0;
        funded = false;
        buyer = address(0);
    }
}