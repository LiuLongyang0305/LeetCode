//https://leetcode.cn/problems/maximum-frequency-score-of-a-subarray/
class Solution {

    func maxFrequencyScore(_ nums: [Int], _ k: Int) -> Int {
        let mod = 1_000_000_007
        var counter = [Int:Int]()
        var curSum = 0
        for num in nums.prefix(k) {
            counter[num,default: 0] += 1
        }
        for (v,c) in counter {
            curSum += fastPowerInner(v, c, mod)
            curSum %= mod
        }
        var ans = curSum

        for i in stride(from: k, to: nums.count, by: 1) {
            //首先删除nums[i - k]
            if let c = counter[nums[i - k]] {
                if c == 1 {
                    curSum -= nums[i - k]
                    counter.removeValue(forKey: nums[i - k])
                } else {
                    curSum -= fastPowerInner(nums[i - k], c, mod)
                    curSum += fastPowerInner(nums[i - k], c - 1, mod)
                    counter[nums[i - k]] = c - 1
                }
                curSum += mod
                curSum %= mod
            }

            //添加nums[k]
            if let c = counter[nums[i]] {
                curSum -= fastPowerInner(nums[i], c, mod)
                curSum += mod
                curSum %= mod
            }
            counter[nums[i],default: 0] += 1
            curSum += fastPowerInner(nums[i], counter[nums[i]]!, mod)
            curSum += mod
            curSum %= mod
            ans = max(ans,curSum)
        }


        return ans
    }
    private func fastPowerInner(_ base: Int, _ exponent: Int, _ mod: Int) -> Int {
        var result = 1
        var b = base % mod
        var e = exponent

        while e > 0 {
            if e & 1 == 1 {
                result = (result * b) % mod
            }
            b = (b * b) % mod
            e >>= 1
        }

        return result
    }
}
