// https://leetcode.cn/problems/sort-items-by-groups-respecting-dependencies/
class Solution {
        //m是小组个数，n是任务个数
    func sortItems(_ n: Int, _ m: Int, _ group: [Int], _ beforeItems: [[Int]]) -> [Int] {
        var groupItems = [[Int]](repeating: [], count: m + n)
        var groupNew = group
        var groupId = m
        for var (i,g) in group.enumerated() {
            if g == -1 {
                groupId += 1
                g = groupId
                groupNew[i] = g
            }
            groupItems[g].append(i)
        }


        var groupGraph = [[Int]](repeating: [], count: groupId + 1)
        var itemGraph = [[Int]](repeating: [], count: n)
        var groupInDeg = [Int](repeating: 0, count: groupId + 1)
        var itemInDeg = [Int](repeating: 0, count: n)


        for (x,dependices) in beforeItems.enumerated() {
            let gx = groupNew[x]
            for y in dependices {
                let gy = groupNew[y]
                if gx != gy {
                    groupGraph[gy].append(gx)
                    groupInDeg[gx] += 1
                } else {
                    itemGraph[y].append(x)
                    itemInDeg[x] += 1
                }
            }
        }

        var groupIds = [Int](0...groupId)
        let groupOrder = topologicalSort(groupGraph, groupInDeg, groupIds)
        guard !groupOrder.isEmpty else {return []}
        var ans = [Int]()

        for g in groupOrder {
            guard !groupItems[g].isEmpty else {
                continue
            }
            let itemsOrder = topologicalSort(itemGraph, itemInDeg, groupItems[g])
            guard !itemsOrder.isEmpty else {
                return []
            }
            ans += itemsOrder
        }

        return ans
    }


    private func topologicalSort(_ graph:  [[Int]],_ _inDegree:  [Int], _ subNodes:[Int] ) -> [Int] {
        var queue = [Int]()
        var inDegree = _inDegree
        for x in subNodes {
            if inDegree[x] == 0 {
                queue.append(x)
            }
        }

        var topoOrder = [Int]()
        while !queue.isEmpty {
            let x = queue.removeFirst()
            topoOrder.append(x)
            for y in graph[x] {
                inDegree[y] -= 1
                if inDegree[y] == 0 {
                    queue.append(y)
                }
            }
        }
        if topoOrder.count < subNodes.count {
            return []
        }
        return topoOrder
    }

}
