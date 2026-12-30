
class Solution1 {
    func countMagicalPairs(_ s: String) -> Int {
        let nums = s.map { Int($0.asciiValue! - 97) }
        let M = nums.count
        print(M)
        let st = _SegmentTreeByArray(nums)

        // 左侧：第一个不同字符数 <= target 的位置
        func binarySearchFirstEqualToInLeftPart(
            target: Int, midIdx: Int
        ) -> Int {
            var l = 0
            var r = midIdx + 1

            while l < r {
                let mid = (l + r) >> 1

                if st.query(mid, midIdx).nonzeroBitCount <= target {
                    r = mid
                } else {
                    l = mid + 1
                }
            }

            return l
        }

        // 左侧：第一个不同字符数 < target 的位置
        func binarySearchLastEqualToInLeftPart(
            target: Int, midIdx: Int
        ) -> Int {
            var l = 0
            var r = midIdx + 1

            while l < r {
                let mid = (l + r) >> 1

                if st.query(mid, midIdx).nonzeroBitCount < target {
                    r = mid
                } else {
                    l = mid + 1
                }
            }

            return l
        }

        // 右侧：第一个不同字符数 >= target 的位置
        func binarySearchFirstEqualToInRightPart(
            target: Int, midIdx: Int
        ) -> Int {
            var l = midIdx
            var r = M

            while l < r {
                let mid = (l + r) >> 1

                if st.query(midIdx, mid).nonzeroBitCount >= target {
                    r = mid
                } else {
                    l = mid + 1
                }
            }

            return l
        }

        // 右侧：第一个不同字符数 > target 的位置
        func binarySearchLastEqualToInRightPart(
            target: Int, midIdx: Int
        ) -> Int {
            var l = midIdx
            var r = M

            while l < r {
                let mid = (l + r) >> 1

                if st.query(midIdx, mid).nonzeroBitCount > target {
                    r = mid
                } else {
                    l = mid + 1
                }
            }

            return l
        }

        func countWhenDiffCnt(
            equalsTo target: Int,
            midIdx: Int
        ) -> Int {

            let i1 = binarySearchFirstEqualToInLeftPart(
                target: target,
                midIdx: midIdx
            )

            let i2 = binarySearchLastEqualToInLeftPart(
                target: target,
                midIdx: midIdx
            )

            let i3 = binarySearchFirstEqualToInRightPart(
                target: target,
                midIdx: midIdx + 1
            )

            let i4 = binarySearchLastEqualToInRightPart(
                target: target,
                midIdx: midIdx + 1
            )

            return (i2 - i1) * (i4 - i3)
        }

        func solve(_ midIdx: Int) -> Int {
            let maxDiffCharsCnt = max(
                st.query(0, midIdx).nonzeroBitCount,
                st.query(midIdx + 1, M - 1).nonzeroBitCount
            )

            var sb = 0

            for diffCnt in 1...maxDiffCharsCnt {
                sb += countWhenDiffCnt(
                    equalsTo: diffCnt,
                    midIdx: midIdx
                )
            }

            return sb
        }

        var ans = 0

        // 枚举分界点 j
        for j in 0..<(M - 1) {
            ans += solve(j)
        }

        return ans
    }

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

        private func build(
            _ node: Int,
            _ l: Int,
            _ r: Int,
            _ nums: [Int]
        ) {
            if l == r {
                tree[node] = (1 << nums[l])
                return
            }

            let mid = (l + r) >> 1

            build(node << 1, l, mid, nums)
            build(node << 1 | 1, mid + 1, r, nums)

            tree[node] = tree[node << 1] | tree[node << 1 | 1]
        }

        func query(_ left: Int, _ right: Int) -> Int {
            return query(1, 0, n - 1, left, right)
        }

        private func query(
            _ node: Int,
            _ l: Int,
            _ r: Int,
            _ ql: Int,
            _ qr: Int
        ) -> Int {
            if ql <= l && r <= qr {
                return tree[node]
            }

            let mid = (l + r) >> 1
            var res = 0

            if ql <= mid {
                res |= query(
                    node << 1,
                    l,
                    mid,
                    ql,
                    qr
                )
            }

            if qr > mid {
                res |= query(
                    node << 1 | 1,
                    mid + 1,
                    r,
                    ql,
                    qr
                )
            }

            return res
        }
    }
}



class Solution {
    func countMagicalPairs(_ s: String) -> Int {
        let nums = s.map { Int($0.asciiValue! - 97) }
        let M = nums.count

        // leftCnt[i][d]：以 i 为右端点，恰好有 d 种不同字符的子串数量
        var leftCnt = [[Int]](
            repeating: [Int](repeating: 0, count: 27),
            count: M
        )

        // rightCnt[i][d]：以 i 为左端点，恰好有 d 种不同字符的子串数量
        var rightCnt = [[Int]](
            repeating: [Int](repeating: 0, count: 27),
            count: M
        )

        // 预处理左侧
        var lastPos = [Int](repeating: -1, count: 26)

        for i in 0..<M {
            lastPos[nums[i]] = i

            let positions = lastPos.filter { $0 >= 0 }.sorted()
            let N = positions.count

            for diffCnt in 1...N {
                let right = positions[N - diffCnt]
                let left = diffCnt == N ? -1 : positions[N - diffCnt - 1]

                leftCnt[i][diffCnt] = right - left
            }
        }

        // 预处理右侧
        var nextPos = [Int](repeating: M, count: 26)

        for i in stride(from: M - 1, through: 0, by: -1) {
            nextPos[nums[i]] = i

            let positions = nextPos.filter { $0 < M }.sorted()
            let N = positions.count

            for diffCnt in 1...N {
                let left = positions[diffCnt - 1]
                let right = diffCnt == N ? M : positions[diffCnt]

                rightCnt[i][diffCnt] = right - left
            }
        }

        // 枚举分界点
        var ans = 0

        for j in 0..<(M - 1) {
            let maxDiffCnt = min(
                leftCnt[j].lastIndex(where: { $0 > 0 }) ?? 0,
                rightCnt[j + 1].lastIndex(where: { $0 > 0 }) ?? 0
            )

            for diffCnt in 1...maxDiffCnt {
                ans += leftCnt[j][diffCnt] * rightCnt[j + 1][diffCnt]
            }
        }

        return ans
    }
}

