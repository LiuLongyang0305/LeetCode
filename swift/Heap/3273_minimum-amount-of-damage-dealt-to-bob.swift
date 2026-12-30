// https://leetcode.cn/problems/minimum-amount-of-damage-dealt-to-bob/
class Solution {
    struct Monster:Comparable {
        static func < (lhs: Solution.Monster, rhs: Solution.Monster) -> Bool {
            return lhs.time * rhs.damage < rhs.time * lhs.damage
        }
        var time:Int
        var damage:Int
    }
    func minDamage(_ power: Int, _ damage: [Int], _ health: [Int]) -> Int {
        let ms = (0..<damage.count).map { Monster(time: (health[$0] - 1) / power + 1, damage: damage[$0])}
        var heap = Heap<Monster>(ms)
        var remainTotalDamage = damage.reduce(0) {$0 + $1}
        var ans = 0
        var s = 0
        while let min = heap.popMin() {
            s += min.time
            ans += s * min.damage
        }
        return ans
    }
}
