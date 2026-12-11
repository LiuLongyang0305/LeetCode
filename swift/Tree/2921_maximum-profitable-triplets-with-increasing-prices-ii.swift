// https://leetcode.cn/problems/maximum-profitable-triplets-with-increasing-prices-ii/
class _SegmentTreeByArray {
    private var tree: [Int]
    private let n: Int

    init(_ nums: [Int]) {
        self.n = nums.count
        self.tree = [Int](repeating: 0, count: n * 4)
        if n > 0 {
            build(1, 0, n - 1, nums)
        }
    }

    // 构建线段树
    private func build(_ node: Int, _ l: Int, _ r: Int, _ nums: [Int]) {
        if l == r {
            tree[node] = nums[l]
            return
        }
        let mid = (l + r) >> 1
        build(node << 1, l, mid, nums)
        build(node << 1 | 1, mid + 1, r, nums)
        tree[node] = max(tree[node << 1] , tree[node << 1 | 1])
    }

    // 单点更新
    func update(_ index: Int, _ val: Int) {
        update(1, 0, n - 1, index, val)
    }

    private func update(_ node: Int, _ l: Int, _ r: Int, _ idx: Int, _ val: Int) {
        if l == r {
            tree[node] = val
            return
        }
        let mid = (l + r) >> 1
        if idx <= mid {
            update(node << 1, l, mid, idx, val)
        } else {
            update(node << 1 | 1, mid + 1, r, idx, val)
        }
        tree[node] = max(tree[node << 1] , tree[node << 1 | 1])
    }

    // 区间查询
    func query(_ left: Int, _ right: Int) -> Int {
        return query(1, 0, n - 1, left, right)
    }

    private func query(_ node: Int, _ l: Int, _ r: Int, _ ql: Int, _ qr: Int) -> Int {
        if ql <= l && r <= qr {
            return tree[node]
        }
        let mid = (l + r) >> 1
        var res = 0
        if ql <= mid {
            res = max(res, query(node << 1, l, mid, ql, qr))
        }
        if qr > mid {
            res = max(res,query(node << 1 | 1, mid + 1, r, ql, qr))
        }
        return res
    }
}



class Solution {
    private struct ProfitAndCnt:Comparable {
        static func < (lhs: Solution.ProfitAndCnt, rhs: Solution.ProfitAndCnt) -> Bool {
            if lhs.profit == rhs.profit {
                return lhs.cnt < rhs.cnt
            }
            return lhs.profit < rhs.profit
        }

        var profit:Int
        var cnt:Int

    }
    func maxProfit(_ prices: [Int], _ profits: [Int]) -> Int {
        let maxPrice = prices.max()!

        let leftProfitsSegmentTree = _SegmentTreeByArray([Int](repeating: 0, count: maxPrice + 5))
        var leftPriceToMaxProfit = [Int:Int]()


        let rightleftProfitsSegmentTree = _SegmentTreeByArray([Int](repeating: 0, count: maxPrice + 5))
        var priceToProfits = [[Int:Int]](repeating: [:], count: maxPrice + 5)
        var priceToProfitsHeap = [Heap<ProfitAndCnt>](repeating: Heap<ProfitAndCnt>(), count: maxPrice + 5)


        let M = prices.count
        for i in 1..<M {
            let (price,profit) = (prices[i],profits[i])
            priceToProfits[price][profit,default: 0] += 1
        }

        for (price,counter) in priceToProfits.enumerated() {
            guard !counter.isEmpty else {continue}
            var heap = Heap<ProfitAndCnt>()
            for (p,c) in counter {
                heap.insert(ProfitAndCnt(profit: p, cnt: c))
            }
            priceToProfitsHeap[price] = heap
        }

        for (p,heap) in priceToProfitsHeap.enumerated() {
            guard !heap.isEmpty else {continue}
            rightleftProfitsSegmentTree.update(p, heap.max!.profit)
        }
        //第一个数据加入堆
        leftProfitsSegmentTree.update(prices[0], profits[0])
        leftPriceToMaxProfit[prices[0]] = profits[0]


        func removeFromRightPart(_ pr:Int, _ pf: Int) {

            // print("****** pr = \(pr)  pf = \(pf) *******")
            priceToProfits[pr][pf,default: 0] -= 1

            var curHeap = priceToProfitsHeap[pr]
            let curCnt = priceToProfits[pr][pf]!
            let curMax = curHeap.max!.profit
            if curCnt > 0 {
                curHeap.insert(ProfitAndCnt(profit: pf, cnt: curCnt))
            }
            // print(" counter = \(priceToProfits[pr])")
            while let max =  curHeap.max, max.cnt != priceToProfits[pr][max.profit]! {
                let _ = curHeap.popMax()
            }
            // print("curHeap  = \(curHeap.unordered)")
            let newMaxProfit = curHeap.max?.profit ?? 0
            if newMaxProfit != curMax {
                rightleftProfitsSegmentTree.update(pr, newMaxProfit)
            }
            priceToProfitsHeap[pr] = curHeap
        }

        func addToLeftPart(_ pr: Int, _ pf: Int) {
            if let curMaxProfit = leftPriceToMaxProfit[pr] {
                if pf > curMaxProfit {
                    leftPriceToMaxProfit[pr] = pf
                    leftProfitsSegmentTree.update(pr, pf)
                }
            } else {
                leftPriceToMaxProfit[pr] = pf
                leftProfitsSegmentTree.update(pr, pf)
            }
        }


        var ans = -1
        //枚举j
        for j in 1..<(M - 1) {

            let (pr,pf) = (prices[j],profits[j])
            //首先移除pr里面的pf

            removeFromRightPart(pr, pf)

            let lmax = leftProfitsSegmentTree.query(1, pr - 1)
            let rmax = rightleftProfitsSegmentTree.query(pr + 1, maxPrice)
            if lmax != 0 && rmax != 0 {
                // print("i = \(j) pr = \(pr) pf = \(pf)  lmax= \(lmax)  rmax = \(rmax)")
                ans = max(ans,pf + lmax + rmax)
            }
            //左侧加上
            addToLeftPart(pr, pf)
        }

        return ans
    }
}
