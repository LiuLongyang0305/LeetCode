
// https://leetcode.cn/problems/maximum-billboard-revenue/
class Solution {
    func maxRevenue(_ positions: [Int], _ revenue: [Int], _ gap: Int, _ boost: Int) -> Int {
        let n = positions.count
        
        // pre[i] = 在 [0..<i] 范围内放普通广告牌的最大收益
        // suf[i] = 在 [i..<n] 范围内放普通广告牌的最大收益
        var pre = [0] + revenue // pre[i] 表示前i个城市(0..<i)的最优
        var suf = [Int](repeating: 0, count: n + 1)
        
        // 用记忆化搜索构建 pre 和 suf
        // preDP(i): 在 [0..<i] 放普通广告牌的最大收益
        var preMemo = [Int](repeating: -1, count: n + 1)
        func preDP(_ i: Int) -> Int {
            if i == 0 { return 0 }
            if preMemo[i] != -1 { return preMemo[i] }
            // 不选第 i-1 个城市
            var best = preDP(i - 1)
            // 选第 i-1 个城市
            // 找最后一个位置 <= positions[i-1] - gap 的城市
            let target = positions[i - 1] - gap
            var lo = 0, hi = i - 2, last = -1
            while lo <= hi {
                let mid = (lo + hi) >> 1
                if positions[mid] <= target { last = mid; lo = mid + 1 }
                else { hi = mid - 1 }
            }
            let val = revenue[i - 1] + (last == -1 ? 0 : preDP(last + 1))
            best = max(best, val)
            preMemo[i] = best
            return best
        }
        
        // sufDP(i): 在 [i..<n] 放普通广告牌的最大收益
        var sufMemo = [Int](repeating: -1, count: n + 1)
        func sufDP(_ i: Int) -> Int {
            if i >= n { return 0 }
            if sufMemo[i] != -1 { return sufMemo[i] }
            // 不选第 i 个城市
            var best = sufDP(i + 1)
            // 选第 i 个城市
            let target = positions[i] + gap
            var lo = i + 1, hi = n - 1, nxt = n
            while lo <= hi {
                let mid = (lo + hi) >> 1
                if positions[mid] >= target { nxt = mid; hi = mid - 1 }
                else { lo = mid + 1 }
            }
            best = max(best, revenue[i] + sufDP(nxt))
            sufMemo[i] = best
            return best
        }
        
        // 构建
        for i in 1...n { _ = preDP(i) }
        for i in 0..<n { _ = sufDP(i) }
        
        // 全普通
        var ans = preDP(n)
        
        // 枚举数字广告牌
        for i in 0..<n {
            // 左侧：普通广告牌，位置 <= positions[i] - 2*gap
            let leftTarget = positions[i] - 2 * gap
            var lo = 0, hi = i - 1, last = -1
            while lo <= hi {
                let mid = (lo + hi) >> 1
                if positions[mid] <= leftTarget { last = mid; lo = mid + 1 }
                else { hi = mid - 1 }
            }
            let leftBest = last == -1 ? 0 : preDP(last + 1)
            
            // 右侧：普通广告牌，位置 >= positions[i] + 2*gap
            let rightTarget = positions[i] + 2 * gap
            var lo2 = i + 1, hi2 = n - 1, nxt = n
            while lo2 <= hi2 {
                let mid = (lo2 + hi2) >> 1
                if positions[mid] >= rightTarget { nxt = mid; hi2 = mid - 1 }
                else { lo2 = mid + 1 }
            }
            let rightBest = nxt == n ? 0 : sufDP(nxt)
            
            ans = max(ans, leftBest + boost * revenue[i] + rightBest)
        }
        
        return ans
    }
}
