//
//  TernaryOperateDemo.swift
//  basicUI
//
//  Created by ROS DUL on 27/12/25.
//

import SwiftUI

struct TernaryOperateDemo: View {
    @State private var retangleButton: Bool = false
    var body: some View {
        VStack{
            Button("Click me \(retangleButton.description)") {
                retangleButton.toggle()
            }
            Rectangle()
                .fill(retangleButton ? Color.orange : Color.pink)
                .frame(
                    width: retangleButton ? 300 : 100,
                    height: retangleButton ? 400 : 100)
                .cornerRadius(retangleButton ? 20:5)
        }
        Spacer()
    }
}

#Preview {
    TernaryOperateDemo()
}
