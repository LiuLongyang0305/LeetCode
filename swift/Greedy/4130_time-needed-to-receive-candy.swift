//https://leetcode.cn/problems/time-needed-to-receive-candy/
class Solution {
    func candyDistribution(_ numAdults: Int, _ numChildren: Int) -> Int {

        var childrenCnt = numChildren + 1
        var adultsCnt = numAdults
        var t = 0
        repeat {
            if childrenCnt <= 8 {
                break
            }
            childrenCnt -= 8
            if adultsCnt >= 4 {
                adultsCnt -= 4
            } else {
                if childrenCnt <= 4 - adultsCnt {
                    break
                }
                childrenCnt -= (4 - adultsCnt)
                adultsCnt = 0

            }
            t += 1
        } while childrenCnt > 0
        return t * 5
    }
}
