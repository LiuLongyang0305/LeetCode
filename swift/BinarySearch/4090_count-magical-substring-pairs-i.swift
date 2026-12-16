    // https://leetcode.cn/problems/count-magical-substring-pairs-i/
    class Solution {
        func countMagicalPairs(_ s: String) -> Int {
            let chars = [Character](s)
            let N = chars.count

            func getCounter(_ i: Int, _ toLeft: Bool) -> [Int:Int] {

                var counter = [Int:Int]()
                var charsSet = Set<Character>()

                for j in stride(from: toLeft ? i : (i + 1), to: toLeft ? -1 : N, by: toLeft ? -1 : 1) {
                    charsSet.insert(chars[j])
                    counter[charsSet.count,default: 0] += 1
                }

                return counter
            }

            var ans = 0
            for j in stride(from: 0, to: N - 1, by: 1) {
                let leftCounter = getCounter(j, true)
                let rightCounter = getCounter(j, false)


                for (k,c) in leftCounter {
                    if let c1 = rightCounter[k] {
                        ans += c * c1
                    }
                }

            }


            return ans
        }
    }
