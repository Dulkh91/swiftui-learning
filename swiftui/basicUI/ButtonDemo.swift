//
//  ButtonDemo.swift
//  basicUI
//
//  Created by ROS DUL on 26/12/25.
//

import SwiftUI

struct ButtonDemo: View {
    @State var Title: String = "This is my title"
    var body: some View {
        VStack {
            Text(Title)
                .padding()
            Button ("Click me!"){
                self.Title = "It was clicked"
            }
            .accentColor(Color.red)
            Button {
                self.Title = "Click me #2"
            } label: {
                Text("Save".uppercased())
                    .foregroundColor(.white)
                    .padding()
                    .padding(.horizontal,10)
                    .background(
                        Color.blue
                            .cornerRadius(10)
                            .shadow(radius: 5)
                    )
                
            }
            
            Button {
                self.Title = "Button #3"
            } label: {
                Circle()
                    .fill(Color.white)
                    .frame(width: 60, height: 60)
                    .shadow(radius: 10)
                    .overlay {
                        Image(systemName: "heart.fill")
                            .foregroundColor(Color.pink)
                            .font(.largeTitle)
                    }
            }


            Button {
                self.Title = "Button #4"
            } label: {
                Text("Like me")
                    .font(.headline)
                    .padding()
                    .padding(.horizontal, 15)
                    .background(
                        Capsule()
                            .stroke(Color.blue, lineWidth: 1.5)
                        
                    )
            }

        }
    }
}

#Preview {
    ButtonDemo()
}
