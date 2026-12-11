// https://leetcode.cn/problems/maximum-gcd-sum-of-a-subarray/
func _gcd(_ a: Int, _ b: Int) -> Int {
    return 0 == b ? a : _gcd(b, a % b)
}
class Solution {
    private typealias Pair = (sum: Int,len: Int)
    func maxGcdSum(_ nums: [Int], _ k: Int) -> Int {
        let maxVal = nums.max()!
        var ans = k == 1 ? (maxVal * maxVal) : 0
        var g1 = [Int:Pair]()
        for num in nums {
            var g2:[Int:Pair] = [num: (num,1)]
            for (g,(s,l)) in g1 {
                let gnew = _gcd(g, num)
                if let p2 = g2[gnew] {
                    if p2.len < l + 1 {
                        g2[gnew] = (s + num, l + 1)
                    }
                } else {
                    g2[gnew] = (s + num, l + 1)
                }
                if (g2[gnew]?.len ?? 0) >= k && (g2[gnew]?.sum ?? 0) * gnew > ans {
                    ans = (g2[gnew ]?.sum ?? 0) * gnew
                }
            }
            g1 = g2
        }
        return ans
    }
}
