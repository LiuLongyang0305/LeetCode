    // https://leetcode.cn/problems/longest-subarray-with-restricted-pair-sums/
    class Solution {
        func maxSubarray(_ nums: [Int]) -> Int {
            let mx = nums.max()!
            var cnt = [Int](repeating: 0, count: 2 * mx + 1)
            var ans = 1
            var left = 0
            for i in 0..<nums.count {
                let x = nums[i]
                while cnt[x] > 0 {
                    let y = nums[left]
                    left += 1
                    var j = left
                    while j < i {
                        cnt[y + nums[j]] -= 1
                        cnt[abs(y - nums[j])] -= 1
                        j += 1
                    }
                }
                var j = left
                while j < i {
                    cnt[x + nums[j]] += 1
                    cnt[abs(x - nums[j])] += 1
                    j += 1
                }
                ans = max(ans, i - left + 1)
            }
            return ans
        }
    }
