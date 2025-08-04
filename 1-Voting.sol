// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Voting {
    // 存储候选人的得票数
    mapping(address => uint256) public candidateVotes;
    // 记录所有候选人
    address[] public candidates;
    // 防止重复添加候选人
    mapping(address => bool) public isExit;
    // 合约拥有者
    address public owner;

    constructor() {
        owner = msg.sender;
    }

    function vote(address _addr) public {
        if (!isExit[_addr]) {
            isExit[_addr] = true;
            candidates.push(_addr);
        }
        candidateVotes[_addr] += 1;
    }

    function getVotes(address _addr) public view returns (uint256) {
        return candidateVotes[_addr];
    }

    function resetVotes() public {
        require(msg.sender == owner, "You are not the owner");
        uint256 len = candidates.length;
        for(uint i = 0; i < len; i ++) {
            candidateVotes[candidates[i]] = 0;
        }
    }
}
