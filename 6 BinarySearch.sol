// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract BinarySearchContract {
    uint[] public testArray = [0,3,5,6,8,14,66,87];

    function BinarySearch(uint targetNum) public view returns(int) {
        uint left =  0;
        uint right = testArray.length;

        while (left < right) {
            uint mid = left + (right - left) / 2;
            if (testArray[mid] == targetNum) {
                return int(mid);
            } else if (testArray[mid] < targetNum) {
                left = mid + 1;
            } else {
                right = mid;
            }
        }
        return -1;
    }
}