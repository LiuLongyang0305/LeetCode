    // https://leetcode.cn/problems/longest-resilient-subarray-i/
class Solution {
    func resilientSubarray(_ nums: [Int], _ k: Int) -> Int {

        let copy = nums.map { $0 % k}
        var ans = 1
        let M = copy.count
        var i = 0
        while i < M {
            var j = i
            while j < M && copy[j] == copy[i] {
                if (j - i) * copy[i] % k == 0 {
                    ans = max(ans, j - i + 1)
                }
                j += 1
            }
            i = j
        }
        return ans
    }
}
