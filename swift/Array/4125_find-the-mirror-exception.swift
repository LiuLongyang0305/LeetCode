    // https://leetcode.cn/problems//
    class Solution {
        func findMirrorException(_ nums: [Int]) -> Int {
            let set = Set<Int>(nums)
            for num in nums {
                if num < 10 {continue}
                if let mirrorNum = Int(String("\(num)".reversed())) {
                    if !set.contains(mirrorNum) {
                        return num
                    }
                }
            }
            return -1
        }
    }
