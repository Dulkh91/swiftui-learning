//
//  SpacerDemo.swift
//  basicUI
//
//  Created by ROS DUL on 19/12/25.
//

import SwiftUI

struct SpacerDemo: View {
    var body: some View {
        HStack (spacing: 0){
            Spacer()
                .frame(height: 10)
                .background(Color.orange)
            Rectangle()
                .fill(Color.cyan)
                .frame(width: 50,height: 50)
            Spacer()
                .frame(height: 10)
                .background(Color.orange)
            
            Rectangle()
                .fill(Color.pink)
                .frame(width: 50,height: 50)
            Spacer()
                .frame(height: 10)
                .background(Color.orange)
            
            Rectangle()
                .fill(Color.secondary)
                .frame(width: 50,height: 50)
            
            Spacer()
                .frame(height: 10)
                .background(Color.orange)
        }
        
        
        HStack{
            Image(systemName: "heart.fill")
                .font(.largeTitle)
            Spacer()
            Image(systemName: "star")
                .font(.largeTitle)
                
        }
        .padding()
        
    }
}

#Preview {
    SpacerDemo()
}
