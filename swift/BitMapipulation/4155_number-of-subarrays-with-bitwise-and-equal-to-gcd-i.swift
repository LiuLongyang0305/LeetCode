// https://leetcode.cn/problems/number-of-subarrays-with-bitwise-and-equal-to-gcd-i/
class Solution {
    private struct State {
        var andValue:Int
        var gcdValue:Int
        var smallestIdx:Int
    }
    func countSubarrays(_ nums: [Int]) -> Int {
        var data = [State]()
        var ans = 0
        let M = nums.count
        for i in 0..<M {
            let x = nums[i]
            data = unique(data.map {
                State(andValue: $0.andValue & x, gcdValue: _gcd($0.gcdValue, x), smallestIdx: $0.smallestIdx)
            } + [State(andValue: x, gcdValue: x, smallestIdx: i)])
            let N = data.count
            for k in 0..<N {
                let (av,gv,left) = (data[k].andValue,data[k].gcdValue,data[k].smallestIdx)
                if av == gv {
                    let right = (k + 1) < N ? (data[k + 1].smallestIdx - 1) : i
                    ans += right - left + 1
                }
            }
        }
        return ans
    }
    func _gcd(_ a: Int, _ b: Int) -> Int {
        return 0 == b ? a : _gcd(b, a % b)
    }

    private func unique(_ oldData:[State]) -> [State] {
        var data = [State]()
        for s in oldData {
            guard let l = data.last  else {
                data.append(s)
                continue
            }
            guard l.andValue != s.andValue || s.gcdValue != l.gcdValue else  {
                continue
            }
            data.append(s)

        }
        return data
    }
}
