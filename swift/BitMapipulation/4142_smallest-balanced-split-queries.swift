    //https://leetcode.cn/problems/smallest-balanced-split-queries/
    class Solution {
        func balancedSplits(_ s: String, _ queries: [String]) -> [Int] {
            let sToNums = s.map { Int($0.asciiValue!) - 97}
            let N = sToNums.count
            var preffix = [Int](repeating: 0, count: N)
            for i in 0..<N {
                preffix[i] = (i == 0 ? 0 : preffix[i - 1]) | (1 << sToNums[i])
            }
            var suffix = [Int](repeating: 0, count: N)
            for i in stride(from: N - 1 , through: 0, by: -1) {
                suffix[i] = (i == N - 1 ? 0 : suffix[i + 1]) | (1 << sToNums[i])
            }


            var memo = [String:Int]()
            func solve(_ q: String) -> Int {
                if let v = memo[q] {
                    return v
                }
                let mask = getMask(of: q)

                var l = 0
                var r = N - 1
                while l < r {
                    let mid = (l + r) >> 1
                    if (preffix[mid] & mask).nonzeroBitCount < (suffix[mid + 1] & mask).nonzeroBitCount {
                        l = mid + 1
                    } else {
                        r = mid
                    }
                }
               guard l >= 0 && l + 1 <= N - 1 else {
                   memo[q] = -1
                   return -1
               }
                let t = (preffix[l] & mask).nonzeroBitCount == (suffix[l + 1] & mask).nonzeroBitCount ? l : -1
                memo[q] = t
                return t
            }


            return queries.map {solve($0)}
        }

        private func getMask(of str: String) -> Int {
            var ans = 0
            let f = Int(str.first!.asciiValue!) - 97
            let s = Int(str.last!.asciiValue!) - 97
            for i in f...s {
                ans |= (1 << i)
            }
            return ans
        }
    }
