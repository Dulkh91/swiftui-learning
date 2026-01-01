//
//  ColorDemo.swift
//  basicUI
//
//  Created by ROS DUL on 17/12/25.
//

import SwiftUI

struct ColorDemo: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 50)
//            .fill(Color.gray)
//            .fill(Color.secondary)
//            .fill(Color(UIColor.secondarySystemBackground))
            .fill(Color("CustomColor"))
            .frame(width: 250, height: 200)
//            .shadow(radius: 36)
            .shadow(color: .red.opacity(0.4), radius: 5, x: 1, y: 30)
    }
}

#Preview {
    ColorDemo()
}
