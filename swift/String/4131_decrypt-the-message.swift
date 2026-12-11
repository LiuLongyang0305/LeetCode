// https://leetcode.cn/problems/decrypt-the-message/
    class Solution {
        let alphabet = "abcdefghijklmnopqrstuvwxyz"
        func decryptMessage(_ s: String) -> String {
            let compoments = s.components(separatedBy: " ")
            var ans = ""
            for sub in compoments {
                let cs = sub.components(separatedBy: "#")
                ans.append("\(shiftString(cs[0], by: -Int(cs[1])!)) ")
            }
            ans.removeLast()
            return ans
        }
        func _shiftCharacter(_ ch: Character, by x: Int) -> Character? {
            let isUppercase = ch.isUppercase

            guard let scalar = ch.asciiValue else { return nil }

            let base: UInt8 = isUppercase ? 65 : 97 // 'A' 或 'a'
            let index = (Int(scalar - base) + x) % 26
            let wrappedIndex = index < 0 ? index + 26 : index

            let shiftedScalar = UInt8(wrappedIndex) + base
            return Character(UnicodeScalar(shiftedScalar))
        }
        private func shiftString(_ str: String, by x: Int) -> String {
            return String(str.map({ ch in
                _shiftCharacter(ch, by: x)!
            }))
        }
    }
