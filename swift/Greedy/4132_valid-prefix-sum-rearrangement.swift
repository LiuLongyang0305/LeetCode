    // https://leetcode.cn/problems/valid-prefix-sum-rearrangement/
    class Solution {
        func rearrangeArray(_ nums: [Int], _ k: Int) -> [Int] {
            var ans = nums.sorted()
            let M = nums.count
            var s = 0
            for (i,v) in ans.enumerated()  {
                 s += v
                if s < k {
                    continue
                }
                if s == k {
                    if i == M - 1 || ans[0] == ans.last! {
                        return []
                    }
                    if v == ans.last! {
                        ans.swapAt(0, i)
                    }
                    ans.swapAt(i, M - 1)
                }
            }
            return ans
        }
    }
