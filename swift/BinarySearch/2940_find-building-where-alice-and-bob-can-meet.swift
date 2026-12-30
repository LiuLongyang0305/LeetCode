// https://leetcode.cn/problems/find-building-where-alice-and-bob-can-meet/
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
        tree[node] = max(tree[node << 1], tree[node << 1 | 1])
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
            res = max(res,query(node << 1, l, mid, ql, qr))
        }
        if qr > mid {
            res = max(query(node << 1 | 1, mid + 1, r, ql, qr),res)
        }
        return res
    }
}

    class Solution {
        func leftmostBuildingQueries(_ heights: [Int], _ queries: [[Int]]) -> [Int] {
            let st = _SegmentTreeByArray(heights)
            let N = heights.count
            func solve(_ p1: Int, _ p2: Int) -> Int {
                guard p1 != p2 else {return p1}
                if heights[p1] < heights[p2] {
                    return p2
                }
                guard p2 < N - 1 else {return -1}
                let t = st.query(p2 + 1, N - 1)
                let target = max(heights[p2],heights[p1])
                guard t > target else {return -1}
                var l = p2 + 1
                var r = N - 1

                while l < r {
                    let mid = (l + r) >> 1
                    let t = st.query(p2 + 1, mid)
                    if t > target {
                        r = mid
                    } else {
                        l = mid + 1
                    }
                }

                return l
            }
            return queries.map { solve(min($0[0], $0[1]),max($0[0], $0[1])) }
        }
    }
