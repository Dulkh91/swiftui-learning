//
//  StackDemo.swift
//  basicUI
//
//  Created by ROS DUL on 18/12/25.
//

import SwiftUI

struct StackDemo: View {
//   Memo:
//    Vstack -> Vertical
//    HStack -> Horizontal
//    ZStack -> zIndex ( back to front)
    
    
    var body: some View {
        
        
//        VStack(alignment: .leading, spacing: nil) {
//            Rectangle()
//                .fill(.brown)
//                .frame(width: 300, height: 300)
//            Rectangle()
//                .fill(.blue)
//                .frame(width: 200, height: 200)
//            Rectangle()
//                .fill(.red)
//                .frame(width: 100, height: 100)
//        }
        
        
//        VStack{
//            Rectangle()
//                .fill(.brown)
//                .frame(width: 100, height: 100)
//            Rectangle()
//                .fill(.blue)
//                .frame(width: 100, height: 100)
//            Rectangle()
//                .fill(.red)
//                .frame(width: 100, height: 100)
//        }
        
        
        HStack(alignment: .bottom){
            Text("Hello")
                .font(.caption)
                .foregroundColor(.gray)
            Text("5")
                .font(.title)
        }
        
        
        
        ZStack {
            Rectangle()
                .fill(.pink)
                .frame(width: 350,height: 600)
            
            VStack{
                Rectangle()
                    .fill(.cyan)
                    .frame(width: 150,height: 150)
                
                Rectangle()
                    .fill(.blue)
                    .frame(width: 150,height: 150)
                HStack {
                    Rectangle()
                        .fill(.purple)
                        .frame(width: 70,height: 50)
                    
                    Rectangle()
                        .fill(.blue)
                        .frame(width: 70,height: 100)
                    Rectangle()
                        .fill(.yellow)
                        .frame(width: 70,height: 100)
                    
                }
                .background(Color.white)
            }
            
            
        }
        
        
        
        
    }
}

#Preview {
    StackDemo()
}
