//
//  PaddingDemo.swift
//  basicUI
//
//  Created by ROS DUL on 18/12/25.
//

import SwiftUI

struct PaddingDemo: View {
    var body: some View {
        VStack(alignment: .leading){
            Text("Hello Padding")
                .font(.largeTitle)
                .padding(.bottom, 2)
            Text("Hello I'm Dul and now is learning swiftui from youtub and AP add more every day because want to be iOS developer.")
    
        }
        .padding()
        .background(
            Color.white
                .cornerRadius(10)
                .shadow(color: Color.black.opacity(0.3), radius: 10, x: 0.0, y: 10)
        
        )
        .padding()
        
    }
}

#Preview {
    PaddingDemo()
}
