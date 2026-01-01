//
//  extracting function.swift
//  basicUI
//
//  Created by ROS DUL on 26/12/25.
//

import SwiftUI

struct extracting_function: View {
    @State private var backgroundColor: Color = Color.yellow
    var body: some View {
        ZStack{
            backgroundColor
                .edgesIgnoringSafeArea(.all)
                
            VStack{
                headerTitle()
                subHeader()
            }
            
        }
    
    }
    
    
}


func headerTitle()-> some View{
    Text("Hello, World!")
        .font(.largeTitle)
        .frame(maxWidth: .infinity)
        .background(Color.green)
}
func subHeader()-> some View{
    Text("Hello Dul")
        .font(.title)
}

#Preview {
    extracting_function()
}
