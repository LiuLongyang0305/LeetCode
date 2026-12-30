    // https://leetcode.cn/problems/maximum-reachable-level/
    class Solution {
        func maxLevel(_ x: Int, _ fastRate: Int, _ slowRate: Int, _ t: Int) -> Int {
            if x >= 70 {
                return min(100,x + t / slowRate)
            }
            func getTimeToLevel70() -> Int {
                if x >= 70 {
                    return 0
                }
                return (70 - x) * fastRate
            }

            let t1 = getTimeToLevel70()
            guard t1 <= t else {
                return x + t / fastRate
            }
            return min(100,70 + (t - t1) / slowRate)
        }
    }
