    // https://leetcode.cn/problems/permutation-difference-between-two-strings-ii/
    class Solution1 {
        func findPermutationDifference(_ s: String, _ t: String) -> Int {
            var i = 0
            var charToIndices = [Character:[Int]]()
            var charToIdx = [Character:Int]()
            for ch in s {
                charToIndices[ch,default: []].append(i)
                i += 1
            }
            for (ch,_) in charToIndices {
                charToIdx[ch] = 0
            }
            i = 0
            var ans = 0
            for ch in t {
                ans += abs(i - (charToIndices[ch]![charToIdx[ch]!]))
                charToIdx[ch,default: 0] += 1
                i += 1
            }
            return ans
        }
    }

class Solution {
        func findPermutationDifference(_ s: String, _ t: String) -> Int {
            let setChars = Set<Character>(s)
            let sChars = [Character](s)
            let tChars = [Character](t)
            var ans = 0
            let M = sChars.count
            for ch in setChars {
                var j = 0
                for i in 0..<M {
                    if ch == sChars[i]  {
                        while j < M && tChars[j] != ch {
                            j += 1
                        }
                        ans += abs(i - j)
                        j += 1
                    }
                }
            }
            return ans
        }
    }
