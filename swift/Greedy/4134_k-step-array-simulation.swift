//https://leetcode.cn/problems/k-step-array-simulation/
class Solution {
    func simulateArray(_ nums: [Int], _ k: Int) -> [Int] {
        guard k > 0 else {
            return nums
        }
        var copy = nums
        let M = copy.count
        for i in 0..<M {
            let addLeft = (i > 0 && nums[i] > nums[i - 1]) ? 1 : 0
            let addRight = (i < M - 1 && nums[i] <= nums[i + 1]) ? -1 : 0
            copy[i] += addLeft + addRight
        }
        return simulateArray(copy, k - 1)
    }
}
