//
//  UselessWidget.swift
//  UselessWidget
//
//  Created by Lê Quân on 19/9/26.
//

import WidgetKit
import SwiftUI
import ActivityKit

struct UselessWidget: Widget {
    var body: some WidgetConfiguration {
        ActivityConfiguration(for: UselessAttributes.self) { context in
            HStack(spacing: 15) {
                Image(systemName: "hand.tap.fill")
                    .foregroundColor(.red)
                    .font(.title)
                
                VStack(alignment: .leading) {
                    Text("Cảnh báo ngoan cố!")
                        .font(.caption)
                        .foregroundColor(.gray)
                    Text(context.state.message)
                        .font(.headline)
                        .foregroundColor(.white)
                }
                Spacer()
                Text("\(context.state.tapCount)")
                    .font(.system(size: 28, weight: .bold, design: .monospaced))
                    .foregroundColor(.red)
            }
            .padding()
            .background(Color.black)
        } dynamicIsland: { context in
            DynamicIsland {
                DynamicIslandExpandedRegion(.leading) {
                    HStack {
                        Image(systemName: "exclamationmark.triangle.fill")
                            .foregroundColor(.yellow)
                        Text("Vô dụng")
                            .font(.caption)
                            .bold()
                    }
                }
                DynamicIslandExpandedRegion(.trailing) {
                    Text("\(context.state.tapCount) lần")
                        .font(.caption)
                        .bold()
                        .foregroundColor(.red)
                }
                DynamicIslandExpandedRegion(.bottom) {
                    VStack(spacing: 10) {
                        Text(context.state.message)
                            .font(.subheadline)
                            .bold()
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        
                        // Nút bấm tăng lượt trực tiếp trên Dynamic Island
                        Button(intent: IncrementTapIntent()) {
                            Label("ĐỪNG BẤM!", systemImage: "hand.tap.fill")
                                .font(.caption)
                                .fontWeight(.bold)
                                .padding(.vertical, 6)
                                .padding(.horizontal, 16)
                                .background(Color.red)
                                .foregroundColor(.white)
                                .clipShape(Capsule())
                        }
                        .buttonStyle(.plain)
                    }
                }
            } compactLeading: {
                Image(systemName: "hand.tap.fill")
                    .foregroundColor(.red)
            } compactTrailing: {
                Text("\(context.state.tapCount)")
                    .font(.system(size: 14, weight: .bold, design: .monospaced))
                    .foregroundColor(.red)
            } minimal: {
                Image(systemName: "hand.tap.fill")
                    .foregroundColor(.red)
            }
        }
    }
}
