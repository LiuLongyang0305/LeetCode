    // https://leetcode.cn/problems/design-an-array-statistics-tracker/
    class StatisticsTracker {

        private var values = [Int]()
        private var sum = 0
        private var conter = [Int:Int]()

        //堆顶元素，懒删除堆
        private var heap = Heap<NumAndCnt>()
        private var sortedValues = [Int]()
        private struct NumAndCnt: Comparable {
            static func < (lhs: StatisticsTracker.NumAndCnt, rhs: StatisticsTracker.NumAndCnt) -> Bool {
                if lhs.cnt == rhs.cnt {
                    return lhs.num < rhs.num
                }
                return lhs.cnt > rhs.cnt
            }
            
            var num: Int
            var cnt: Int
        }
        init() {

        }

        func addNumber(_ number: Int) {
            addNum(number)
        }

        func removeFirstAddedNumber() {
            let f = values.removeFirst()
            sum -= f
            conter[f,default: 0] -= 1
            heap.insert(NumAndCnt(num: f, cnt: conter[f]!))
            remove(f)
        }

        func getMean() -> Int {
            return sum / values.count
        }

        func getMedian() -> Int {
            let N = sortedValues.count
            return sortedValues[N / 2]
        }

        func getMode() -> Int {
            while let min = heap.min, min.cnt != (conter[min.num] ?? 0) {
                heap.popMin()
            }
            return heap.min!.num
        }

        private func addNum(_ val: Int) {
            values.append(val)
            conter[val,default: 0] += 1
            heap.insert(NumAndCnt(num: val, cnt: conter[val]!))
            sum += val
            insert(val)
        }

        private func insert(_ val: Int) {
            guard !sortedValues.isEmpty else {
                sortedValues.append(val)
                return
            }
            if let f = sortedValues.first, val <= f {
                sortedValues.insert(val, at: 0)
                return
            }
            if let l = sortedValues.last, l <= val {
                sortedValues.append(val)
                return
            }
            var l = 0
            var r = sortedValues.count - 1
            while l < r {
                let mid = (l + r) >> 1
                if sortedValues[mid] > val {
                    r = mid
                } else {
                    l = mid + 1
                }
            }
            sortedValues.insert(val, at: l)
        }

        private func remove(_ val: Int) {
            var l = 0
            var r = sortedValues.count - 1
            while l < r {
                let mid = (l + r) >> 1
                if sortedValues[mid] >= val {
                    r = mid
                } else {
                    l = mid + 1
                }
            }
            sortedValues.remove(at: l)
        }
    }
