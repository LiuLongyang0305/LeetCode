    // https://leetcode.cn/problems/maximum-elegance-of-a-k-length-subsequence/
    class Solution {
        private struct Project {
            var profit:Int
            var categorie:Int
        }
        func findMaximumElegance(_ items: [[Int]], _ k: Int) -> Int {
            let sortedItems = items.map { Project(profit: $0[0], categorie: $0[1])}.sorted { p1, p2 in
                return p1.profit > p2.profit
            }
            var ans = 0
            var totalProfit = 0
            var visited = Set<Int>()
            var dumplicate = [Int]()
            for (i,pro) in sortedItems.enumerated() {
                let (p,c) = (pro.profit,pro.categorie)
                if i < k {
                    totalProfit += p
                    if !visited.insert(c).inserted {
                        dumplicate.append(p)
                    }
                } else {
                    guard !dumplicate.isEmpty else {continue}
                    guard !visited.contains(c) else {continue}
                    totalProfit += p - dumplicate.last!
                    dumplicate.removeLast()
                    visited.insert(c)
                }
                ans = max(ans,totalProfit + visited.count * visited.count)
            }
            return ans
        }
    }
