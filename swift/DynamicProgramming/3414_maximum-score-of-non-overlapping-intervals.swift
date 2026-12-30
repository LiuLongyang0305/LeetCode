//https://leetcode.cn/problems/maximum-score-of-non-overlapping-intervals/
class Solution {
    private typealias Range = (l:Int,r:Int,weight:Int,idx:Int)
    private typealias Pair = (weight:Int,indices:[Int])
    func maximumWeight(_ intervals: [[Int]]) -> [Int] {
        let sortedRanges:[Range] = unique(intervals)
        let M = sortedRanges.count
//
        var memo = [[Pair?]](repeating: [Pair?](repeating: nil, count: 5), count: M + 5)

        func next(_ idx: Int) -> Int {
            guard sortedRanges.last!.l > sortedRanges[idx].r else {
                return M
            }
            var l = idx + 1
            var r = M - 1
            while l < r {
                let mid = (l + r) >> 1
                if sortedRanges[mid].l > sortedRanges[idx].r {
                    r = mid
                } else {
                    l = mid + 1
                }
            }
            return l
        }





        func dfs(_ idx:Int, _ remainK: Int) -> (Int,[Int]) {
            guard remainK > 0 else {
                return (0,[])
            }
            guard idx < M else {
                return (0,[])
            }
            if let p = memo[idx][remainK] {
                return p
            }
            //不选择
            var (maxWeight,choosedIndices) =  dfs(idx + 1, remainK)
            choosedIndices.sort()
            //假设选择
            let (newWeight,newChoosedIndices)  = dfs(next(idx), remainK - 1)
            if newWeight + sortedRanges[idx].weight > maxWeight {
                maxWeight = newWeight + sortedRanges[idx].weight
                choosedIndices = [sortedRanges[idx].idx] + newChoosedIndices
                choosedIndices.sort()
            } else if newWeight + sortedRanges[idx].weight == maxWeight {
                let indices = ([sortedRanges[idx].idx] + newChoosedIndices).sorted()
                choosedIndices = lexicographicallySmallest(choosedIndices, indices)

            }
            memo[idx][remainK] = (maxWeight,choosedIndices)
            return (maxWeight,choosedIndices)
        }

        return dfs(0, 4).1
    }

    private struct Boundry:Hashable {
        var l:Int
        var r:Int
    }
    private func unique(_ intervals:[[Int]]) -> [Range] {
        var rangeToWeightAndIdx = [Boundry:(weight:Int,idx:Int)]()
        for (i,iv) in intervals.enumerated() {
            let (l,r,w) = (iv[0],iv[1],iv[2])
            let key =  Boundry(l: l, r: r)
            if var p = rangeToWeightAndIdx[key] {
                guard p.weight < w else {continue}
                p = (w,i)
                rangeToWeightAndIdx[key] = p
            } else {
                rangeToWeightAndIdx[key] = (w,i)
            }
        }
        var ans:[Range] = []
        for (b,p) in rangeToWeightAndIdx {
            ans.append((b.l,b.r,p.weight,p.idx))
        }
        return ans.sorted { r1, r2 in
            if r1.l == r2.l {
                return r1.r < r2.r
            }
            return r1.l < r2.l
        }
    }
    private func lexicographicallySmallest<T: Comparable>(_ a: [T], _ b: [T]) -> [T] {
        for (x, y) in zip(a, b) {
            if x < y { return a }
            if y < x { return b }
        }
        return a.count <= b.count ? a : b
    }
}
