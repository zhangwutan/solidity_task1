// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// ✅ 反转字符串 (Reverse String)
// 题目描述：反转一个字符串。输入 "abcde"，输出 "edcba"
contract ReverseStringContract {

    function ReverseString(string memory strInput) public  pure returns(string memory) {
        bytes memory input = bytes(strInput);
        uint len = input.length;
        bytes memory output = new bytes(len);
        for (uint i = 0; i < len; i++) {
            output[i] = input[len - i - 1];
        }
        return string(output);
    }

}
