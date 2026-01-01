//
//  AminateDemo.swift
//  basicUI
//
//  Created by ROS DUL on 27/12/25.
//

import SwiftUI

struct AminateDemo: View {
    @State private var isAminate: Bool = false
    var body: some View {
        VStack{
            Rectangle()
                .fill(isAminate ? Color.pink : Color.black)
                .frame(width: isAminate ? 300: 200,
                       height: isAminate ? 300:100)
                .rotationEffect(Angle(degrees: isAminate ? 365:0))
                .offset(y: isAminate ? 0: 100)
                
                .cornerRadius(10)
                
            
            Spacer()
            Button("Click Button"){
//                withAnimation(.default) {
//                    isAminate.toggle()
//                }
                
//                withAnimation(.default.delay(2.0)) {
//                    isAminate.toggle()
//                }
                
                withAnimation(.default
                    .repeatCount(5, autoreverses: true)) {
                       isAminate.toggle()
                   }
                
            }
            Spacer()
        }
    }
}

#Preview {
    AminateDemo()
}
