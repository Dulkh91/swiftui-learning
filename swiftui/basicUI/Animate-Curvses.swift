//
//  Animate-Curvses.swift
//  basicUI
//
//  Created by ROS DUL on 28/12/25.
//

import SwiftUI

struct Animate_Curvses: View {
    @State private var isButton: Bool = false
    var body: some View {
        ZStack{
            Color.yellow.opacity(0.3)
                .edgesIgnoringSafeArea(.all)
            VStack{
                BtnChangColor(isButton: $isButton)
                Spacer()
                
                Rectangle()
                    .fill(Color.pink)
                   .frame(width: isButton ? 5 : 300, height: 100)
                   .cornerRadius(15)
                   .animation(.spring(
                    response: 1.0,
                    dampingFraction: 0.2,
                    blendDuration: 0
                    
                   ), value: isButton)
                
//                Rectangle()
//                    .fill(Color.blue)
//                    .frame(width: isButton ? 5 : 300, height: 100)
//                    .cornerRadius(10)
//                    .animation(.linear(duration: 1),value: isButton)
//                
//                Rectangle()
//                    .fill(Color.red)
//                    .frame(width: isButton ? 5: 300, height: 100)
//                    .cornerRadius(10)
//                    .animation(.easeIn(duration: 1),value: isButton)
//                
//                Rectangle()
//                    .frame(width: isButton ? 5:300, height: 100)
//                    .cornerRadius(10)
//                    .animation(Animation.easeOut(duration: 1), value: isButton)
                
                Spacer()
            }
        }
    }
}


#Preview {
    Animate_Curvses()
}

struct BtnChangColor: View {
    @Binding var isButton: Bool
    var body: some View {
        Button("Click Me"){
            isButton.toggle()
        }
        .font(.title)
        .padding(.horizontal)
        .background(
            Capsule()
                .stroke(.blue, lineWidth: 2)
        )
    }
}
