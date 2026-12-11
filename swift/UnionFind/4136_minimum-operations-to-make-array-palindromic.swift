    // https://leetcode.cn/problems/minimum-operations-to-make-array-palindromic/
    class Solution {
        func minOperations(_ nums: [Int]) -> Int {
            var fa = [Int:Int]()

            func find(x: Int) -> Int {
                if nil == fa[x] {
                    fa[x] = x
                }
                if fa[x]! != x {
                    fa[x] = find(x: fa[x]!)
                }
                return fa[x]!
            }

            var ans = 0
            let M = nums.count
            var i = 0
            var j = M - 1
            while i < j {
                let x = find(x: nums[i])
                let y = find(x: nums[j])
                if x != y {
                    fa[x] = y
                    ans += 1
                }
                i += 1
                j -= 1
            }

            return ans
        }
    }
