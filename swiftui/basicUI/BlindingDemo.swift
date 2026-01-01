//
//  BlindingDemo.swift
//  basicUI
//
//  Created by ROS DUL on 27/12/25.
//

import SwiftUI

struct BlindingDemo: View {
    @State private var bgColor: Color = Color.green
    @State private var myTitle: String = "title"
    
    var body: some View {
        ZStack{
            bgColor
                .edgesIgnoringSafeArea(.all)
            VStack{
                ButtonView(bgColor: $bgColor, myTitle: $myTitle)
                textView(title: myTitle)
                
                
            }
            
        }
        
        
    }
}

struct ButtonView: View {
    @Binding var bgColor:Color
    @Binding var myTitle: String
    var body: some View {
        VStack{
            Button {
                bgColor = Color.yellow
                myTitle = "It was click me"
            } label: {
                Text("Change Color")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding()
                    .padding(.horizontal, 30)
                    .background(Color.blue)
                    .cornerRadius(10)
                    .shadow(radius: 5)
                    
            }

        }
        
        
    }
    

    
}
func textView(title: String)-> some View{
    Text(title)
        .font(.largeTitle)
        .foregroundColor(.white)
}


#Preview {
    BlindingDemo()
}
