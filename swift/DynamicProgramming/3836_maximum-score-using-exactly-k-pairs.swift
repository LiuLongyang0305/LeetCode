//https://leetcode.cn/problems/maximum-score-using-exactly-k-pairs/
class Solution {
    private let INF = Int.max / 10
    func maxScore(_ nums1: [Int], _ nums2: [Int], _ k: Int) -> Int {

        let N = nums1.count
        let M = nums2.count
        var memo = [[[Int?]]](repeating: [[Int?]](repeating: [Int?](repeating: nil, count: k + 5), count: M + 5), count: N + 5)
        func dfs(_ i: Int, _ j: Int, _ remianK: Int) -> Int {
            guard remianK > 0 else {
                return 0
            }
            guard i < N && j < M else {
                return -INF
            }
            if let v = memo[i][j][remianK] {
                return v
            }
            //假设选择当前i和j
            let ans = max(dfs(i + 1, j,remianK),dfs(i, j + 1, remianK),nums1[i] * nums2[j] + dfs(i + 1, j + 1, remianK - 1))
            memo[i][j][remianK] = ans
            return ans
        }

        return dfs(0, 0, k)
    }
}
