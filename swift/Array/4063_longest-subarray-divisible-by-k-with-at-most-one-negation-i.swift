// https://leetcode.cn/problems/longest-subarray-divisible-by-k-with-at-most-one-negation-i/
    class Solution {
        func longestSubarray(_ nums: [Int], _ k: Int) -> Int {
            var ans = longestSubarrayDevideByK(nums, k)
            var copy = nums
            for i in 0..<nums.count {
                copy[i] *= -1
                ans = max(ans,longestSubarrayDevideByK(copy, k))
                copy[i] *= -1
            }
            return ans
        }
        private func longestSubarrayDevideByK(_ nums: [Int], _ k: Int) -> Int {
            var remainderToFirstPosition = [Int:Int]()
            remainderToFirstPosition[0] = -1
            var ans = 0
            var sum = 0
            for (r,v) in nums.enumerated() {
                sum = (sum + v % k + k) % k
                if let l = remainderToFirstPosition[sum] {
                    ans = max(ans,r - l)
                } else {
                    remainderToFirstPosition[sum] = r
                }
            }
            return ans
        }
    }
