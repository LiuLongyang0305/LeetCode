 // https://leetcode.cn/problems/count-valid-k-distance-strings/
class Solution {

    func countValidStrings(_ n: Int, _ k: Int) -> Int {
        let MOD = 1_000_000_007
        return _fastPower(26, k, MOD) * _fastPower(25, n - k, MOD) % MOD
    }
    private func _fastPower(_ base:Int, _ exp: Int,_ mod: Int) -> Int {
        var ans = 1
        var curExp = exp
        var curBase = base
        while curExp > 0 {
            if(1 == curExp & 1) {
                ans = ans * curBase % mod
            }
            curBase = curBase * curBase % mod
            curExp = curExp >> 1
        }
        // print("base = \(base)  exp = \(exp)  ans = \(ans)")
        return ans
    }
}
