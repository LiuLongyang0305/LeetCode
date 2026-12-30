// https://leetcode.cn/problems/repeated-string-match-ii/
class Solution {
    func repeatedStringMatch(_ a: String, _ b: String, _ x: Int, _ y: Int) -> Bool {
        let N = a.count
        let M = b.count
        let length = M * y
        guard N * x >= length else {
            return false
        }
        let buildLength = N * M / _gcd(M, N)
        let target = String(repeating: b, count: min(y,buildLength / M))
        let source = String(repeating: a, count: target.count / N + 2)
        guard let idx = source.range(of: target)?.lowerBound else {
            return false
        }
        let dis = source.distance(from: source.startIndex, to: idx)

        return dis + length <= N * x
    }
    func _gcd(_ a: Int, _ b: Int) -> Int {
        return 0 == b ? a : _gcd(b, a % b)
    }
}
