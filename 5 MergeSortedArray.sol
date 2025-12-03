// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
contract MergeSortedArrayContract {

    function mergeSortedArray(uint[] memory array0, uint[] memory array1) public pure returns (uint[] memory) {
        uint[] memory result = new uint[](100);
        uint sum = array0.length + array1.length;
        uint index0 = 0;
        uint index1 = 0;
        for (uint i = 0; i < sum; i++) {
            if (index0 >= array0.length) {
                result[i] = array1[index1];
                index1++;
                continue;
            } else if (index1 >= array1.length) {
                result[i] = array0[index0];
                index0++;
                continue;
            }
            if (array0[index0] < array1[index1]) {
                result[i] = array0[index0];
                index0++;
            } else {
                result[i] = array1[index1];
                index1++;
            }
        }
        return result;
    }
}