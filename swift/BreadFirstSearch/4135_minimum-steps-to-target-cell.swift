    //https://leetcode.cn/problems/minimum-steps-to-target-cell/
class Solution {
    private typealias Position = (x:Int,y:Int)
    private typealias Direction = (dx:Int,dy:Int)
    private let dirs:[Direction] = [(-1,0),(0,1),(1,0),(0,-1)]
    func minStepsToTarget(_ grid: [[Int]], _ target: [Int]) -> Int {
        let M = grid.count
        let N = grid[0].count
        let targetPosition: Position = (target[0],target[1])
        var step = 1
        var queue = [Position]()
        var visited = [[Bool]](repeating: [Bool](repeating: false, count: N), count: M)
        for j in 0..<N {
            //第一行向上打开，则可以进入
            if grid[0][j] & 1 != 0 {
                visited[0][j] = true
                queue.append((0,j))
            }
            if grid[M - 1][j] & (1 << 2) != 0 {
                visited[M - 1][j] = true
                queue.append((M - 1,j))
            }
            for r in 0..<M {
                if grid[r][0] & (1 << 3) != 0 {
                    visited[r][0] = true
                    queue.append((r,0))
                }
                if grid[r][N - 1] & (1  << 1) != 0 {
                    visited[r][N - 1] = true
                    queue.append((r, N - 1))
                }
            }
        }

        while !queue.isEmpty {
            guard !queue.contains(where: { $0 == targetPosition}) else {
                return step
            }
            step += 1
            var newQueue = [Position]()
            for (x,y) in queue {
                for (i,(dx,dy)) in dirs.enumerated() {
                    if grid[x][y] & (1 << i) != 0 {
                        let nx = x + dx
                        let ny = y + dy
                        guard nx >= 0 && nx < M && ny >= 0 && ny < N && !visited[nx][ny] else {
                            continue
                        }
                        visited[nx][ny] = true
                        newQueue.append((nx,ny))
                    }
                }
            }
            queue = newQueue
        }
        return -1
    }
}
