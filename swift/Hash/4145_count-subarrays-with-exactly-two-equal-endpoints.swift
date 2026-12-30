    // https://leetcode.cn/problems/count-subarrays-with-exactly-two-equal-endpoints/
    class Solution {
        func countSubarrays(_ nums: [Int]) -> Int {
            var ans = 0
            var existedNums  = Set<Int>()
            for num in nums {
                if existedNums.insert(num).inserted {

                } else {
                    ans += 1
                }
            }
            return ans
        }
    }
