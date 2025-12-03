// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Roman2IntContract {
    mapping (bytes1 => uint) transMap;
    constructor () {
        transMap["M"] = 1000;
        transMap["D"] = 500;
        transMap["C"] = 100;
        transMap["L"] = 50;
        transMap["X"] = 10;
        transMap["V"] = 5;
        transMap["I"] = 1;
    }
    function Roman2Int(string memory inputStr) public view returns (uint) {
        bytes memory input = bytes(inputStr);
        uint len = input.length;
        int sum = 0;
        for (uint i = 0; i < len; i++) {
            uint curNum = transMap[input[i]];
            if (i < len - 1) {
                uint nextNum = transMap[input[i + 1]];
                if (curNum < nextNum) {
                    sum -= int(curNum);
                    continue;
                }
            }
            sum += int(curNum);
        }
        return uint(sum);
    }
}