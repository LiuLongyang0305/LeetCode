// https://leetcode.cn/problems/count-almost-equal-pairs-ii/
class Solution1 {
    func countPairs(_ nums: [Int]) -> Int {
        var ans = 0
        var counter = [Int: Int]()

        // 必须排序，避免不同位数的数字漏算
        for x in nums.sorted() {
            let candidates = getAllCandidates(of: x)

            for c in candidates {
                if let v = counter[c] {
                    ans += v
                }
            }

            counter[x, default: 0] += 1
        }

        return ans
    }

    private func getAllCandidates(of num: Int) -> Set<Int> {
        var ans = Set<Int>()
        ans.insert(num)

        let ds = getDigits(of: num)

        // 交换一次
        for nds in getDigitsArrayWhenSwapOneTime(of: ds) {
            ans.insert(getNum(from: nds))

            // 再交换一次
            for nnds in getDigitsArrayWhenSwapOneTime(of: nds) {
                ans.insert(getNum(from: nnds))
            }
        }

        return ans
    }

    private func getNum(from arr: [Int]) -> Int {
        var ans = 0
        for d in arr {
            ans *= 10
            ans += d
        }
        return ans
    }

    private func getDigits(of num: Int) -> [Int] {
        if num == 0 {
            return [0]
        }

        var ans = [Int]()
        var t = num

        while t > 0 {
            ans.insert(t % 10, at: 0)
            t /= 10
        }

        return ans
    }

    private func getDigitsArrayWhenSwapOneTime(of digits: [Int]) -> Set<[Int]> {
        var ans = Set<[Int]>()
        let M = digits.count
        var ds = digits

        for l in 0..<M {
            for r in (l + 1)..<M {
                ds.swapAt(l, r)
                ans.insert(ds)
                ds.swapAt(l, r)
            }
        }

        return ans
    }
}

class Solution {
    func countPairs(_ nums: [Int]) -> Int {
        let sortedNums = nums.sorted()
        var ans = 0
        var counter = [Int: Int]()

        var i = 0
        while i < sortedNums.count {
            let x = sortedNums[i]

            var j = i + 1
            while j < sortedNums.count && sortedNums[j] == x {
                j += 1
            }

            let freq = j - i
            let candidates = getAllCandidates(of: x)

            for c in candidates {
                ans += counter[c, default: 0] * freq
            }

            // 相同数字之间也构成近似相等数对
            ans += freq * (freq - 1) / 2

            counter[x, default: 0] += freq
            i = j
        }

        return ans
    }

    private func getAllCandidates(of num: Int) -> Set<Int> {
        var ans = Set<Int>()
        ans.insert(num)

        var digits = [Int]()
        var t = num

        while t > 0 {
            digits.append(t % 10)
            t /= 10
        }

        digits.reverse()

        let M = digits.count

        // 每一位对应的十进制权重
        var weights = [Int](repeating: 1, count: M)
        if M > 1 {
            for i in stride(from: M - 2, through: 0, by: -1) {
                weights[i] = weights[i + 1] * 10
            }
        }

        // 枚举第一次交换
        for l in 0..<M {
            for r in (l + 1)..<M {
                let firstNum = num + (digits[r] - digits[l]) * (weights[l] - weights[r])

                digits.swapAt(l, r)
                ans.insert(firstNum)

                // 枚举第二次交换
                for p in 0..<M {
                    for q in (p + 1)..<M {
                        let secondNum = firstNum + (digits[q] - digits[p]) * (weights[p] - weights[q])
                        ans.insert(secondNum)
                    }
                }

                digits.swapAt(l, r)
            }
        }

        return ans
    }
}

