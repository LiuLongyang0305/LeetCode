// https://leetcode.cn/problems/design-video-sharing-platform/
class VideoSharingPlatform {

    private typealias Info = (watch:Int,like:Int,dislike:Int,video:String,length:Int)
    private var videoToId = [String:Int]()

    private var videoIdToInfo = [Int:Info]()
    var candidateVideoIds = Heap<Int>(0...100000)
    init() {

    }

    func upload(_ video: String) -> Int {
        let id = candidateVideoIds.popMin()!
        videoToId[video] = id
        videoIdToInfo[id] = (0,0,0,video,video.count)
        return id
    }

    func remove(_ videoId: Int) {
        if let (_,_,_,v,n) = videoIdToInfo[videoId] {
            candidateVideoIds.insert(videoId)
            videoIdToInfo.removeValue(forKey: videoId)
            videoToId.removeValue(forKey: v)
        }
    }
    func watch(_ videoId: Int, _ startMinute: Int, _ endMinute: Int) -> String {
        if var info = videoIdToInfo[videoId] {
            info.watch += 1
            videoIdToInfo[videoId] = info
            let r = min(endMinute,info.length - 1)
            return String(info.video.dropFirst(startMinute).dropLast(info.length - 1 - r))
        } else {
            return "-1"
        }
    }

    func like(_ videoId: Int) {
        if var info = videoIdToInfo[videoId] {
            info.like += 1
            videoIdToInfo[videoId] = info
        }
    }

    func dislike(_ videoId: Int) {
        if var info = videoIdToInfo[videoId] {
            info.dislike += 1
            videoIdToInfo[videoId] = info
        }
    }

    func getLikesAndDislikes(_ videoId: Int) -> [Int] {
        if let info = videoIdToInfo[videoId] {
            return [info.like,info.dislike]
        } else {
            return [-1]
        }
        
    }

    func getViews(_ videoId: Int) -> Int {
        return videoIdToInfo[videoId]?.watch ?? -1
    }
}
