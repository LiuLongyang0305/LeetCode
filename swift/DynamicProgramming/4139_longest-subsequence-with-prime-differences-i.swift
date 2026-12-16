// https://leetcode.cn/problems/longest-subsequence-with-prime-differences-i/
class Solution {
    func longestGoodSubsequence(_ nums: [Int]) -> Int {
        return 1 + (nums.count - 1) / 2
    }
}
