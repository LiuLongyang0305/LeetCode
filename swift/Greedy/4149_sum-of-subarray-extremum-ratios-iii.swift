    // https://leetcode.cn/problems/sum-of-subarray-extremum-ratios-iii/
class Solution {
    func extremumRatioSum(_ nums: [Int]) -> Int {
        var ans = 0
        let M = nums.count
        var i = 0
        while i < M {
            var j = i
            while j < M &&  nums[j] == nums[i] {
                j += 1
            }
            let l = j - i
            ans += l * (l + 1) / 2
            i = j
        }
        return ans
    }
}
