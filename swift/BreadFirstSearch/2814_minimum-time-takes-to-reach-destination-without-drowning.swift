// https://leetcode.cn/problems/minimum-time-takes-to-reach-destination-without-drowning/
class Solution {
    private typealias Direction = (dx:Int,dy:Int)
    private let dirs:[Direction] = [(0,1),(0,-1),(-1,0),(1,0)]
    private typealias Positon = (x:Int,y:Int)
    func minimumSeconds(_ land: [[String]]) -> Int {
        let chars = land.map { $0.map { $0.first!}}
        let M = chars.count
        let N = chars[0].count
        var s: Positon = (-1,-1)
        var d: Positon = (-1,-1)
        var submersed = [Positon]()
        var visited = [[Bool]](repeating: [Bool](repeating: false, count: N), count: M)
        var isSubmersed = [[Bool]](repeating: [Bool](repeating: false, count: N), count: M)
        for i in 0..<M {
            for j in 0..<N {
                if chars[i][j] == "S" {
                    s = (i,j)
                }
                if chars[i][j] == "D" {
                    d = (i,j)
                }
                if chars[i][j] == "*" {
                    submersed.append((i,j))
                    isSubmersed[i][j] = true
                }
            }
        }

        var queue = [s]
        var t = 0

        while !queue.isEmpty {
            t += 1
            var newSubmersed = [Positon]()
            for (x,y) in submersed {
                for (dx,dy) in dirs {
                    let nx = x + dx
                    let ny = y + dy
                    guard nx >= 0 && nx < M && ny >= 0 && ny < N  && !isSubmersed[nx][ny] else {continue}
                    if chars[nx][ny] == "." {
                        isSubmersed[nx][ny] = true
                        newSubmersed.append((nx,ny))
                    }
                }
            }
            submersed = newSubmersed
            var newQueue = [Positon]()
            for (x,y) in queue {
                for (dx,dy) in dirs {
                    let nx = x + dx
                    let ny = y + dy
                    guard nx >= 0 && nx < M && ny >= 0 && ny < N  && !visited[nx][ny] && !isSubmersed[nx][ny] else {continue}
                    if chars[nx][ny] == "D"  {return t}
                    if chars[nx][ny] == "." {
                        newQueue.append((nx,ny))
                        visited[nx][ny] = true
                    }
                }
            }
            queue = newQueue

        }



        return -1
    }
}
