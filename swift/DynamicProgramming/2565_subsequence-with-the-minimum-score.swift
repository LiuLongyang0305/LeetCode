// https://leetcode.cn/problems/subsequence-with-the-minimum-score/
class Solution {
    func minimumScore(_ s: String, _ t: String) -> Int {
        let sChars = [Character](s)
        let tChars = [Character](t)
        let M = sChars.count
        let N = tChars.count
        var preffix = [Int](repeating: -1, count: M)
        var j = 0
        for i in 0..<M {
            if j < N && sChars[i] == tChars[j] {
                j += 1
            }
            if j == N {
                return 0
            }
            preffix[i] = j - 1
        }
        var suffix = [Int](repeating: N, count: M)
        j = N - 1
        for i in stride(from: M - 1, through: 0, by: -1) {
            if j >= 0 && sChars[i] == tChars[j] {
                j -= 1
            }
            if j < 0 {
                return 0
            }
            suffix[i] = j + 1
        }
        // print(preffix)
        // print(suffix)
        var ans = min(N - preffix.last! - 1, suffix.first!)
        // print(ans)
        for i in stride(from: 1, to: M - 1, by: 1) {
            ans = max(min(ans, suffix[i + 1] - preffix[i] - 1),0)
        }
        return ans
    }
}
