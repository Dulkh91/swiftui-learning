//
//  Background-Overlay.swift
//  basicUI
//
//  Created by ROS DUL on 18/12/25.
//

import SwiftUI

struct Background_Overlay: View {
    var body: some View {
        Text(/*@START_MENU_TOKEN@*/"Hello, World!"/*@END_MENU_TOKEN@*/)
            .background(
//                Color.green
                
//                LinearGradient(colors: [Color.red, Color.clear], startPoint: .leading, endPoint: .trailing)
//                    .frame(width: 200, height: 100)
                
                Circle()
                    .fill(LinearGradient(colors: [Color.gray, Color.blue], startPoint: .leading, endPoint: .trailing))
                    .frame(width: 100, height: 100)
            )
        
            .background(
                Circle()
                    .fill(LinearGradient(colors: [Color.red,Color.orange], startPoint:.top, endPoint: .bottom))
                    .frame(width: 120, height: 120)
                    .opacity(0.8)
                
            )
        
//        Overlay:
        Circle()
            .fill(Color.red)
            .frame(width: 150, height: 150)
            .overlay {
                Text("1")
                    .font(.largeTitle)
                    .foregroundColor(.white)
            }
//        Learn with image
        Image(systemName: "heart.fill")
            .font(.largeTitle)
            .foregroundColor(.white)
            .background(
                Circle()
                    .fill(
                        LinearGradient(colors: [Color.orange, Color.blue], startPoint: .bottomLeading, endPoint: .topTrailing)
                    )
                    .frame(width: 80, height: 80)
                    .shadow(color: Color.orange ,radius: 5, x: 0.0, y: 5)
                    .overlay(
                        Circle()
                            .fill(Color.blue)
                            .frame(width: 30, height: 30)
                            .overlay(content: {
                                Text("5")
                                    .font(.headline)
                                    .foregroundColor(.white)
                            })
                        , alignment: .bottomTrailing)
            )
            
        
    }
}

#Preview {
    Background_Overlay()
}
