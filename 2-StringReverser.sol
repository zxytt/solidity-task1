// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract ReverseString {
    function reverse(string memory str) public pure returns(string memory) {
        bytes memory strBytes = bytes(str);
        uint256 length = strBytes.length;

        if(length <= 1) {
            return str;
        }
        
        bytes memory reversedBytes = new bytes(length);
        
        // 反转字节数组
        for (uint256 i = 0; i < length; i++) {
            reversedBytes[i] = strBytes[length - 1 - i];
        }
        
        return string(reversedBytes);
    }
}
