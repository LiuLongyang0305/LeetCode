    // https://leetcode.cn/problems/longest-mirror-subsequence/
class Solution {
    func longestMirrorSubsequence(_ nums: [Int]) -> Int {
        let N = nums.count
        var suf = [[Int:Int]](repeating: [:], count: N + 1)
        suf[N] = [0:1]
        for  i in stride(from: N - 1, through: 0, by: -1) {
            let x = nums[i]
            var map = suf[i + 1]
            for (s,mask) in suf[i + 1] {
                map[s + x,default: 0] |= (mask << 1)
            }
            suf[i] = map
        }
        var cur: [Int:Int] = [0:1]
        var ans = 1
        for i in stride(from: 0, to: N - 1, by: 1) {
            let x = nums[i]
            var new = cur
            for (s,mask) in cur {
                new[x + s,default: 0] |= (mask << 1)
            }
            cur = new
            for (s,mask) in cur {
                if let sufLengthMask = suf[i + 1][s] {
                    let maxCommonLength = Int.bitWidth - (sufLengthMask & mask).leadingZeroBitCount - 1
                    ans = max(ans,2 * maxCommonLength)
                }

                if let sufLengthMask = suf[i + 2][s] {
                    let maxCommonLength = Int.bitWidth - (sufLengthMask & mask).leadingZeroBitCount - 1
                    ans = max(ans,2 * maxCommonLength + 1)
                }

            }
        }
        return ans
    }
}
