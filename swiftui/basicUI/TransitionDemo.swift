//
//  TransitionDemo.swift
//  basicUI
//
//  Created by ROS DUL on 28/12/25.
//

import SwiftUI

struct TransitionDemo: View {
    @State private var isTransition: Bool = false
    var body: some View {
        ZStack(alignment: .bottom){
            VStack{
                Button("Transition"){
                    withAnimation(.easeIn) {
                        isTransition.toggle()
                    }
                    
                }
                .padding(.horizontal,15)
                .font(.title)
                .background(
                    Capsule()
                        .stroke(Color.blue,lineWidth: 3)
                )
                
                Spacer()
                    
            }
            if isTransition{
                Rectangle()
                    .frame(height: UIScreen.main.bounds.height * 0.5)
                    .cornerRadius(50)
//                    .transition(.slide)
//                    .transition(.move(edge: .bottom))
//                    .transition(.opacity.animation(Animation.linear))
//                    .transition(AnyTransition.scale.animation(.easeInOut))
                    .transition(.asymmetric(insertion: .move(edge: .bottom),
                                            removal: .opacity.animation(.easeIn)))
                    
            }
            
        }
        .edgesIgnoringSafeArea(.bottom)
        
    }
}

#Preview {
    TransitionDemo()
}
