//
//  StateDemo.swift
//  basicUI
//
//  Created by ROS DUL on 26/12/25.
//

import SwiftUI

struct StateDemo: View {
    
    @State private var backgroundColor: Color = .mint
    @State private var myTitile: String = "My title"
    @State private var count: Int = 0
    
    var body: some View {
        ZStack{
            backgroundColor
                .edgesIgnoringSafeArea(.all)
            
            VStack{
                Text(myTitile)
                    .font(.largeTitle)
                Text("Count: \(count)")
                    .font(.headline)
                
                HStack{
                    Button {
                        self.backgroundColor = .red
                        self.myTitile = "Button1 was click"
                        self.count += 1
                    } label: {
                        Text("Red BG".uppercased())
                            .padding()
                            .padding(.horizontal, 20)
                            .background(
                                Capsule()
                                    .stroke(Color.white, lineWidth: 2)
                            )
                    }

                }
                Button {
                    self.backgroundColor = .brown
                    self.myTitile = "Button2 was click"
                    self.count += 1
                } label: {
                    Text("brown BG".uppercased())
                    
                }

                
            }
            .foregroundColor(Color.white)
            
        }
    }
}

#Preview {
    StateDemo()
}
