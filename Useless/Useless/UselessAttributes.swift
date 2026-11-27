//
//  UselessAttributes.swift
//  Useless
//
//  Created by Lê Quân on 19/9/26.
//

import ActivityKit
import SwiftUI

struct UselessAttributes: ActivityAttributes {
    public struct ContentState: Codable, Hashable {
        var tapCount: Int
        var message: String
        var gioihan: Int // Thêm biến lưu giới hạn ngẫu nhiên
    }
    var appName: String
}
