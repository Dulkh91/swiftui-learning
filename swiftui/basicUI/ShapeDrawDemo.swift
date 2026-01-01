
//  ShapeDrawDemo.swift
//  basicUI
//
//  Created by ROS DUL on 16/12/25.
//

import SwiftUI

struct ShapeDrawDemo: View {
    var body: some View {
        Circle()
//            .fill(Color.red)
//            .frame(width: 10, height: 15)
            .stroke(Color.cyan, style: StrokeStyle(lineWidth: 10, lineCap: .butt, dash: [50]))
            .frame(width: 200, height: 200)
    }
}

#Preview {
    ShapeDrawDemo()
}
