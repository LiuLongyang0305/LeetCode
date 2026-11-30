    // https://leetcode.cn/problems/weighted-range-sum-queries/
class SegmentTreeByArray {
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
        tree[node] = tree[node << 1] + tree[node << 1 | 1]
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
        tree[node] = tree[node << 1] + tree[node << 1 | 1]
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
            res += query(node << 1, l, mid, ql, qr)
        }
        if qr > mid {
            res += query(node << 1 | 1, mid + 1, r, ql, qr)
        }
        return res
    }
}
    class Solution {
        func rangeWeightedSum(_ nums: [Int], _ queries: [[Int]]) -> [Int] {
            var ans = [Int]()
            let leftPart = SegmentTreeByArray(nums)
            for (i,v) in nums.enumerated() {
                leftPart.update(i, (i + 1) * v)
            }
            let rightPart = SegmentTreeByArray(nums)
            for q in queries {
                if q[0] == 1 {
                    rightPart.update(q[1], q[2])
                    leftPart.update(q[1], (q[1] + 1) * q[2])
                } else {
                    ans.append(leftPart.query(q[1], q[2]) - q[1] * rightPart.query(q[1], q[2]))
                }
            }
            return ans
        }
    }
