// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title CounterTracker
 * @author Varsha
 * @notice Tracks a counter value with increment and decrement operations.
 */

contract CounterTracker {

    int256 public  counterValue;

    event CounterChanged(int256 newValue);

    constructor() {
        counterValue = 0;
    }

    function increaseCounter() public {
        counterValue += 1;
        emit CounterChanged(counterValue);
    }

    function decreaseCounter() public {
        counterValue -= 1;
        emit CounterChanged(counterValue);
    }

    function getCounterValue() public view returns (int256) {
        return counterValue;
    }
}