//
//  Conditional-Statement.swift
//  basicUI
//
//  Created by ROS DUL on 27/12/25.
//

import SwiftUI

struct Conditional_Statement: View {
    @State private var isOn: Bool = false
    @State private var isLoading: Bool = false
    
    var body: some View {
        VStack{
            Button("Loading \(isLoading.description)") {
                isLoading.toggle()
            }
            .font(.largeTitle)

            if isLoading{
                ProgressView()
            }
            
            
//            Learning with true and false button
            Button {
                isOn.toggle()
            } label: {
                Text(isOn ? "On".uppercased():"off".uppercased())
                    .font(.largeTitle)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.blue)
                    .cornerRadius(15)
            }
            
            if isOn{
                ZStack{
                    Circle()
                        .fill(Color.yellow.opacity(0.3))
                        .frame(width: 180,height: 180)
                    
                    Circle()
                        .fill(Color.red)
                        .frame(width: 150,height: 150)
                }
                
            }

        }
        Spacer()
        
        
    }
}

#Preview {
    Conditional_Statement()
}
