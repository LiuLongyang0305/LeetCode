    // https://leetcode.cn/problems/count-nodes-that-are-great-enough/
    /**
     * Definition for a binary tree node.
     * public class TreeNode {
     *     public var val: Int
     *     public var left: TreeNode?
     *     public var right: TreeNode?
     *     public init() { self.val = 0; self.left = nil; self.right = nil; }
     *     public init(_ val: Int) { self.val = val; self.left = nil; self.right = nil; }
     *     public init(_ val: Int, _ left: TreeNode?, _ right: TreeNode?) {
     *         self.val = val
     *         self.left = left
     *         self.right = right
     *     }
     * }
     */
    class Solution {
        private typealias Pair = (cnt: Int,values:Heap<Int>)
        func countGreatEnoughNodes(_ root: TreeNode?, _ k: Int) -> Int {

            guard let r = root else {return 0}
            var ans = 0

            func dfs(_ node: TreeNode) -> Pair {
                var subtreeCnt = 0
                var subtreeHeap = Heap<Int>()

                if let l = node.left {
                    let lAns = dfs(l)
                    subtreeCnt += lAns.cnt
                    subtreeHeap = lAns.values
                }
                if let r = node.right {
                    let rAns = dfs(r)
                    subtreeCnt += rAns.cnt
                    subtreeHeap.insert(contentsOf: rAns.values.unordered)
                }

                while subtreeHeap.count > k {
                    let _ = subtreeHeap.popMax()
                }
                if subtreeCnt >= k && node.val > subtreeHeap.max! {
                    ans += 1
                }
                subtreeHeap.insert(node.val)
                if subtreeHeap.count > k {
                    let _ = subtreeHeap.popMax()
                }
                return (subtreeCnt + 1,subtreeHeap)
            }

            let _ = dfs(r)

            return ans
        }
    }
