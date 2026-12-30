//https://leetcode.cn/problems/minimum-cost-to-divide-array-into-subarrays/
class Solution {
    private let INF = Int.max / 2
    func minimumCost(_ nums: [Int], _ cost: [Int], _ k: Int) -> Int {
        let N = nums.count

        let preffixSumOfCost = getPreffixSum(of: cost)
        let preffixSumOfNums = getPreffixSum(of: nums)
        let totalCost = preffixSumOfCost.last!

        var memo = [Int?](repeating: nil, count: N + 2)
        func dfs(idx:Int) -> Int {
            guard idx < N else {
                return 0
            }
            if let v = memo[idx] {
                return v
            }
            var sb = INF
            for end in idx..<N {
                sb = min(sb,preffixSumOfNums[end + 1] * (preffixSumOfCost[end + 1] - preffixSumOfCost[idx]) + k * (totalCost - preffixSumOfCost[idx]) + dfs(idx: end + 1))
            }
            memo[idx] = sb
            return sb
        }
        return dfs(idx: 0)
    }

    private func getPreffixSum(of nums: [Int]) -> [Int] {
        let N = nums.count
        var preffisSum = [Int](repeating: 0, count: N + 1)
        for (i,v) in nums.enumerated() {
            preffisSum[i + 1] = preffisSum[i] + v
        }
        return preffisSum
    }
}
