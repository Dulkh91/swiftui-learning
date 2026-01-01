//
//  FrameDemo.swift
//  basicUI
//
//  Created by ROS DUL on 18/12/25.
//

import SwiftUI

struct FrameDemo: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .font(.title)
            .frame(width: 200)
            .background(Color.orange)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.blue)
            .frame(maxHeight: .infinity, alignment: .top)
            .background(Color.indigo)
            
    }
}

#Preview {
    FrameDemo()
}
