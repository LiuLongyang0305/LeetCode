  // https://leetcode.cn/problems/count-pairs-with-equal-digit-sum-and-index-gap/
    class Solution {
        func countPairs(_ nums: [Int], _ d: Int) -> Int {
            var ans = 0
            var digitSumToIndices = [Int:[Int]]()

            //最后一个小于等于limit的
            func count(_ indices: [Int], _ limit: Int) -> Int {
                if let f = indices.first, f > limit {
                    return 0
                }
                if let l = indices.last, l <= limit {
                    return indices.count
                }
                var l = 0
                var r = indices.count - 1
                while l < r {
                    let mid = (l + r + 1) >> 1
                    if indices[mid] > limit {
                        r = mid - 1
                    } else {
                        l = mid
                    }
                }
                return l + 1
            }


            for (i,v) in nums.enumerated() {
                let s = getDigitsSum(of: v)
                if let indices = digitSumToIndices[s] {
                    ans += count(indices, i - d)
                }
                digitSumToIndices[s,default: []].append(i)
            }
            return ans
        }
        private func getDigitsSum(of num: Int) -> Int {
            var s = 0
            var t = num
            while t > 0 {
                s += (t % 10)
                t /= 10
            }
            return s
        }
    }
