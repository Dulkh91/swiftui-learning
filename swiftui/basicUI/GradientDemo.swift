//
//  GradientDemo.swift
//  basicUI
//
//  Created by ROS DUL on 17/12/25.
//

import SwiftUI

struct GradientDemo: View {
    var body: some View {
        RoundedRectangle(cornerRadius: 20)
            .fill(
//                LinearGradient(gradient: Gradient(colors: [Color.red,Color.blue]),
//                    startPoint: .leading, endPoint: .trailing)
                
                RadialGradient(colors: [Color.blue, Color.orange], center: .bottomLeading, startRadius: 10, endRadius: 500)
            
            )
            .frame(width: 300, height: 400)
        
        Circle()
            .fill(AngularGradient(gradient: Gradient(colors: [Color.orange, Color.purple]), center: .topLeading, angle: .degrees(45)))
            .frame(width: 200, height: 200)
        
    }
}

#Preview {
    GradientDemo()
}
