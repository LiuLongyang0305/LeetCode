// https://leetcode.cn/problems/longest-subsequence-with-prime-differences-ii/
class Solution {
    func longestGoodSubsequence(_ nums: [Int]) -> Int {
        var lastNumToLength = [Int:Int]()
        lastNumToLength[nums.first!] = 1
        for num in nums.dropFirst() {
            var maxLenth = 1
            for (lastEle,length) in lastNumToLength {
                if _isPrimeSafe(abs(num - lastEle)) {
                    maxLenth = max(maxLenth, length + 1)
                }
            }
            lastNumToLength[num] = max(maxLenth, lastNumToLength[num] ?? 0)
        }
        return lastNumToLength.values.max()!
    }
    func _isPrimeSafe(_ n: Int) -> Bool {
        if n <= 1 { return false }
        if n <= 3 { return true }
        if n % 2 == 0 || n % 3 == 0 { return false }
        var i = 5
        while i <= n / i {                 // 等价于 i*i <= n，但不溢出
            if n % i == 0 || n % (i + 2) == 0 { return false }
            i += 6
        }
        return true
    }
}
