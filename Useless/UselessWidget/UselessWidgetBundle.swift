//
//  UselessWidgetBundle.swift
//  UselessWidget
//
//  Created by Lê Quân on 19/9/26.
//

import WidgetKit
import SwiftUI

@main
struct UselessWidgetBundle: WidgetBundle {
    var body: some Widget {
        UselessWidget()
        UselessWidgetControl()
        UselessWidgetLiveActivity()
    }
}
