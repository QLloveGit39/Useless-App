//
//  IncrementTapIntent.swift
//  Useless
//
//  Created by Lê Quân on 19/9/26.
//

import AppIntents
import ActivityKit

struct IncrementTapIntent: LiveActivityIntent {
    static var title: LocalizedStringResource = "Bấm nút trên Dynamic Island"
    
    init() {}
    
    func perform() async throws -> some IntentResult {
        for activity in Activity<UselessAttributes>.activities {
            let nextCount = activity.content.state.tapCount + 1
            let limit = activity.content.state.gioihan // Lấy giới hạn ngẫu nhiên hiện tại
            
            let messages = [
                "What!",
                "Mắt dính đờm?",
                "T đang rất nghiêm túc!",
                "Bấm phím âm lượng làm gì?",
                "STFU!",
                "Dừng lại đi son, xin đấy!",
                "Tay robot à?",
                "Cảnh báo lần 1!",
                "Cảnh báo lần 2!",
                "Cảnh báo lần cuối!",
                "Lỳ vcl",
                "Sắp có biến rồi đấy!",
                "Vẫn bấm tiếp à?",
                "Đừng trách t nhé!",
                "Hệ thống đang quá tải!",
                "Sắp sập rồi đấy...",
                "LẦN CUỐI CÙNG!!!"
            ]
            
            let msg = nextCount >= limit ? "TỰ HỦY!!!" : messages[min(nextCount - 1, messages.count - 1)]
            let updatedState = UselessAttributes.ContentState(tapCount: nextCount, message: msg, gioihan: limit)
            
            await activity.update(
                ActivityContent<UselessAttributes.ContentState>(
                    state: updatedState,
                    staleDate: nil
                )
            )
            
            // Tự đóng Live Activity khi đạt mốc giới hạn
            if nextCount >= limit {
                await activity.end(dismissalPolicy: .immediate)
            }
        }
        return .result()
    }
}
