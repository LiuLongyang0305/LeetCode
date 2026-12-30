    //https://leetcode.cn/problems/count-good-arrays/
class Solution {
    private let MOD = 1_000_000_007
    func countGoodArrays(_ nums: [Int]) -> Int {
        let N = nums.count
        var memo = [[Int]](repeating: [Int](repeating: -1, count: 105), count: N)
        func dfs(_ idx: Int, _ preV: Int) -> Int {
            guard idx < N else {return 1}
            guard memo[idx][preV] == -1 else {
                return memo[idx][preV]
            }
            let hi = nums[idx]
            let lower = (preV == 0) ? 1 : max(1, preV - 1)
            let upper = (preV == 0) ? hi : min(hi,preV + 1)
            guard lower <= upper else {
                memo[idx][preV] = 0
                return 0
            }
            var ans = 0
            for v in lower...upper {
                ans += dfs(idx + 1, v)
                ans %= MOD
            }
            memo[idx][preV] = ans
            return ans
        }
        return dfs(0, 0)
    }
}
