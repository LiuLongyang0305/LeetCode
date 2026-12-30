    // https://leetcode.cn/problems/count-the-number-of-good-partitions/
    class Solution {
        private typealias Pair = (l:Int,r:Int)
        func numberOfGoodPartitions(_ nums: [Int]) -> Int {
            var numToIndicesPair = [Int:Pair]()
            for (i,v) in nums.enumerated() {
                var p: Pair = numToIndicesPair[v] ?? (i,i)
                p.r = i
                numToIndicesPair[v] = p
            }
            let sortedPairs = numToIndicesPair.sorted { p1, p2 in
                if p1.value.l == p2.value.l {
                    return p1.value.r > p2.value.r
                }
                return p1.value.l < p2.value.l
            }

            var mergedPairs = [sortedPairs[0].value]
            for (_,p) in sortedPairs.dropFirst() {
                if  var lp = mergedPairs.last {
                    if p.l > lp.r {
                        mergedPairs.append(p)
                    } else {
                        lp.r = max(lp.r,p.r)
                        mergedPairs[mergedPairs.count - 1] = lp
                    }
                }
            }
            return _fastPower(2, mergedPairs.count - 1, 1_000_000_007)
        }
            //快速幂
        func _fastPower(_ base:Int, _ exp: Int,_ mod: Int) -> Int {
            var ans = 1
            var curExp = exp
            var curBase = base
            while curExp > 0 {
                if(1 == curExp & 1) {
                    ans = ans * curBase % mod
                }
                curBase = curBase * curBase % mod
                curExp = curExp >> 1
            }
            return ans
        }
    }
