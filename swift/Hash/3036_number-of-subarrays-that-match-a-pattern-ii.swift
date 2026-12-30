// https://leetcode.cn/problems/number-of-subarrays-that-match-a-pattern-ii/
struct DoubleHashResult:Hashable {
    var h1: UInt64
    var h2: UInt64
}
struct DoubleStringHasher {

    private struct HashParams {
        let base: UInt64
        let mod: UInt64
    }

    // 使用两个不同的参数组，大幅降低碰撞概率
    private let params = [
        HashParams(base: 131, mod: 1_000_000_007),
        HashParams(base: 137, mod: 1_000_000_009)
    ]

    private var prefixHashes: [[UInt64]] = []
    private var powers: [[UInt64]] = []

    init(_ s: String) {
        let n = s.count
        prefixHashes = Array(repeating: Array(repeating: 0, count: n + 1), count: 2)
        powers = Array(repeating: Array(repeating: 1, count: n + 1), count: 2)

        let chars = Array(s)
        for p in 0..<2 {
            let base = params[p].base
            let mod = params[p].mod

            for i in 0..<n {
                let charValue = UInt64(chars[i].asciiValue ?? 0)
                prefixHashes[p][i + 1] = (prefixHashes[p][i] * base + charValue) % mod
                powers[p][i + 1] = (powers[p][i] * base) % mod
            }
        }
    }

    /// 获取子串的双哈希值
    func getDoubleHash(_ l: Int, _ r: Int) -> DoubleHashResult {
        guard l <= r, l >= 0, r < prefixHashes[0].count - 1 else { return  DoubleHashResult(h1: 0, h2: 0)}

        var result = DoubleHashResult(h1: 0, h2: 0)
        for p in 0..<2 {
            let mod = params[p].mod
            let hash = (prefixHashes[p][r + 1] + mod - (prefixHashes[p][l] * powers[p][r - l + 1]) % mod) % mod
            if p == 0 {
                result.h1 = hash
            } else {
                result.h2 = hash
            }
        }
        return result
    }
}
    class Solution {
        func countMatchingSubarrays(_ nums: [Int], _ pattern: [Int]) -> Int {
            let M = nums.count - 1
            let N = pattern.count
            let sourceHash = DoubleStringHasher(getSourceStr(of: nums))
            let targetValue = DoubleStringHasher(String(pattern.map({ getChar(of: $0)}))).getDoubleHash(0, N - 1)
            var ans = 0
            for i in 0...(M - N) {
                if sourceHash.getDoubleHash(i, N + i - 1) == targetValue {
                    ans += 1
                }
            }
            return ans
        }

        private func getSourceStr(of nums: [Int]) -> String {
            var ans = ""
            let M = nums.count
            for i in 1..<M {
                ans.append(getChar(of: nums[i] - nums[i - 1]))
            }
            return ans
        }
        private func getChar(of diff: Int) -> Character {
            guard diff != 0 else {
                return "b"
            }
            return diff > 0 ? "c" : "a"
        }
    }
