    // https://leetcode.cn/problems/maximum-number-of-ways-to-partition-an-array/
    class Solution {
        func waysToPartition(_ nums: [Int], _ k: Int) -> Int {
            var sums = nums
            var sumToCnt = [Int:Int]()
            for i in stride(from: 1, to:nums.count, by: 1) {
                sums[i] += sums[i - 1]
                sumToCnt[sums[i - 1],default: 0] += 1
            }
            let total = sums.last!
            var ans = 0
            if total & 1 == 0 {
                ans = sumToCnt[total / 2] ?? 0
            }
            var leftPartSumToCnt = [Int:Int]()
            for i in 0..<nums.count {
                let d = k - nums[i]
                if (total + d) & 1 == 0 {
                    ans = max(ans,(leftPartSumToCnt[(total + d) / 2] ?? 0 ) + (sumToCnt[(total - d) / 2] ?? 0))
                }
                leftPartSumToCnt[sums[i],default:0] += 1
                sumToCnt[sums[i],default:0] -= 1
            }
            return ans
        }
    }
