// https://leetcode.cn/problems/count-fertile-pyramids-in-a-land/
    class Solution {
        func countPyramids(_ grid: [[Int]]) -> Int {
            return solve(grid) + solve(grid.reversed())
        }


        private func solve(_ grid:[[Int]]) -> Int {
            let M = grid.count
            let N = grid[0].count
            var memo = [[Int?]](repeating: [Int?](repeating: nil, count: N), count: M)
            var ans = 0
            for i in 0..<M {
                for j in 0..<N {
                    ans += max(dfs(i, j, grid, &memo) - 1,0)
                }
            }
            return ans
        }

        private func dfs(_ i: Int, _ j: Int, _ grid:[[Int]], _ memo:inout [[Int?]]) -> Int{
            if i == grid.count || j < 0 || j == grid[0].count || grid[i][j] == 0 {
                return 0
            }
            if let v = memo[i][j] {
                return v
            }
            let ans1 = dfs(i + 1, j - 1, grid, &memo)
            let ans2 = dfs(i + 1, j, grid, &memo)
            let ans3 = dfs(i + 1, j + 1, grid, &memo)
            memo[i][j] = min(ans1,ans2,ans3) + 1
            return memo[i][j]!
        }
    }
