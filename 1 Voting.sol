// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;


// ✅ 创建一个名为Voting的合约，包含以下功能：
// 一个mapping来存储候选人的得票数
// 一个vote函数，允许用户投票给某个候选人
// 一个getVotes函数，返回某个候选人的得票数
// 一个resetVotes函数，重置所有候选人的得票数
contract Voting {
    mapping(string => uint) public votingInfo;
    string[] public nameList;


    function vote(string memory name) external  {
        if (votingInfo[name] == 0) {
            nameList.push(name);
        }
        votingInfo[name]++;
    }

    function getVotes(string memory name) external view returns(uint) {
        return votingInfo[name];
    }

    function resetVotes() external {
        uint num = nameList.length;
        for (uint i = 0; i < num; i++) {
            votingInfo[nameList[i]] = 0;
        }
        for (uint i = 0; i < num; i++) {
            nameList.pop();
        }
    }
}