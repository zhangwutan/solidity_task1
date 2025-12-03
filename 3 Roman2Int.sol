// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Int2RomanContract {
    mapping (uint => string) transMap;
    constructor() {
        transMap[1000] = "M";
        transMap[900] = "CM";
        transMap[500] = "D";
        transMap[400] = "CD";
        transMap[100] = "C";
        transMap[90] = "XC";
        transMap[50] = "L";
        transMap[40] = "XL";
        transMap[10] = "X";
        transMap[9] = "IX";
        transMap[5] = "V";
        transMap[4] = "IV";
        transMap[1] = "I";
    }
    uint[] numBase = [1000, 900, 500, 400, 100, 90, 50, 40, 10, 9, 5, 4, 1];
    function Int2Roman(uint num) public view returns(string memory) {
        bytes memory result = new bytes(10);
        uint index = 0;
        for (uint i = 0; i < numBase.length; i++) {
            while (num >= numBase[i]) {
                num -= numBase[i];
                bytes memory tmp = bytes(transMap[numBase[i]]);
                for (uint j = 0; j < tmp.length; j++) {
                    result[index] = tmp[j];
                    index++;
                }
            }
            if (num == 0) {
                break;
            }
        }
        bytes memory ret = new bytes(index);
        for (uint i = 0; i < index; i++) {
            ret[i] = result[i];
        }
        return string(ret);
    }
}