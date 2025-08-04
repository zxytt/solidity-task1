// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Mergesortedarray {
    function merge(uint[] memory nums1, uint[] memory nums2) public pure returns (uint[] memory) {
        uint len1 = nums1.length;
        uint len2 = nums2.length;
        uint[] memory result = new uint[](len1 + len2);

        uint i = 0;
        uint j = 0;
        uint k = 0;

        while(i < len1 && j < len2) {
            if (nums1[i] <= nums2[j]) {
                result[k] = nums1[i];
                i++;
            } else {
                result[k] = nums2[j];
                j++;
            }
            k++;
        }

        // 处理nums1中剩余的元素
        while (i < len1) {
            result[k] = nums1[i];
            i++;
            k++;
        }
        
        // 处理nums2中剩余的元素
        while (j < len2) {
            result[k] = nums2[j];
            j++;
            k++;
        }
        
        return result;
    }
}