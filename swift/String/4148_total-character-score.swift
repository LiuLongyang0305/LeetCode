//https://leetcode.cn/problems/total-character-score/
class Solution {
    func calculateScore(_ word: String, _ chars: String, _ limits: [Int]) -> Int {
        let charsSet = [Character](chars)
        var charToLimit = [Character:Int]()
        for (i,ch) in charsSet.enumerated() {
            charToLimit[ch] = limits[i]
        }
        var counter = [Character:Int]()
        var ans = 0
        for ch in word {
            if let l = charToLimit[ch] {
                counter[ch,default: 0] += 1
                if let c = counter[ch],c <= l {
                    ans += 1
                }
            }
        }
        return ans
    }
}
