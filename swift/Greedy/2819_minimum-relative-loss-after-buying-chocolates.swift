        // https://leetcode.cn/problems/minimum-relative-loss-after-buying-chocolates/
   class Solution {
       func minimumRelativeLosses(_ prices: [Int], _ queries: [[Int]]) -> [Int] {
           let sortedPrices = prices.sorted()
           var preffixSum = [Int](repeating: 0, count: prices.count + 1)
           for i in 0..<prices.count {
               preffixSum[i + 1] = preffixSum[i] + sortedPrices[i]
           }
           let M = sortedPrices.count

           func binarySearchForFirstLargeThan(_ target: Int) -> Int? {
               if let last = sortedPrices.last, last <= target {
                   return nil
               }
               if let first = sortedPrices.first, first > target {
                   return 0
               }
               var l = 0
               var r = M - 1
               while l < r {
                   let mid = (l + r) >> 1
                   if sortedPrices[mid] > target {
                       r = mid
                   } else {
                       l = mid + 1
                   }
               }
               return l
           }


           /**
            f(i + 1) - f(i) = p[i] + p[M + i - m] - 2 * k
            令 delta = p[i] + p[M + i - m] - 2 * k
            则i增大，delta逐渐增大。可能是一个从复数到整数的过程
            说明 当i比较小是，f(i + 1) < f(i), f(i)递减
            当i继续增大，某一个时刻delta = 0， f(i)到达最小值
            i继续增大，f(i + 1) > f(i), f(i)递增
            有次f(i)存在最小值，最小值在delta = 0 时，接下来就是找到这个值。
            */

           func solveWhenExistTwoSegments(_ k: Int, _ m: Int,_ splitIdx: Int) -> Int {
               //left: 0..<idx
               //right: idx..<M
               var left = max(0,m - (M - splitIdx))
               var right = min(m,splitIdx)
               let delataLimit = 2 * k
               while left < right {
                   let mid = (left + right) >> 1
                   let delta = sortedPrices[mid] + sortedPrices[M + mid - m] - delataLimit
                   if delta >= 0 {
                       right = mid
                   } else {
                       left = mid + 1
                   }
               }
               let rightChoosed = m - left
               return preffixSum[left] + 2 * k * rightChoosed - (preffixSum[M] - preffixSum[M - rightChoosed])
           }


           func solve(_ k:Int, _ m: Int) -> Int {

               //所有价格都大于k,都是bob付k,剩下的alice支付
               if sortedPrices[0] >= k {
                   return 2 * k * m - (preffixSum[M] - preffixSum[M - m])
               }

               //都小于等于k,Bob付费全部
               guard let firstIdxOfLargerThanK = binarySearchForFirstLargeThan(k) else {
                   return preffixSum[m]
               }
               return solveWhenExistTwoSegments(k, m, firstIdxOfLargerThanK)
           }
           return queries.map { solve($0[0], $0[1])}
       }
   }
