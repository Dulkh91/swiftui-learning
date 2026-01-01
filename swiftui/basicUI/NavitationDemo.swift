//
//  NavitationDemo.swift
//  basicUI
//
//  Created by ROS DUL on 29/12/25.
//

import SwiftUI

struct NavitationDemo: View {
    var body: some View {
        /*
        NavigationView {
            ScrollView{
                ForEach(1..<20){ index in
                    Text("Hello h\(index)")
                        .font(.title)
                }
            }
            .navigationTitle("My hearder")
//            .navigationBarTitleDisplayMode(.inline)
//            .navigationBarTitleDisplayMode(.automatic)
            .navigationBarTitleDisplayMode(.large)
//            .navigationBarHidden(true)
        }
         */
        
        NavigationView {
            
            ScrollView {
                
                NavigationLink("Hello Second screen") {
                    SecondScreenDemo()
                }
                
                NavigationLink("MyTitle", destination: Text("Third Screen"))
                Text("Text Hello")
                Text("Text Hello2")
            }
            .navigationBarItems(
                leading: HStack{
                    Image(systemName: "person.fill")
                    Image(systemName: "star.fill")
                },
                trailing: Image(systemName: "gear"))
        
        }
    
        
        
    }
        
}

struct SecondScreenDemo: View {
    @Environment(\.presentationMode) var presentationMode
    var body: some View {
        ZStack(alignment: .topTrailing){
            Color.yellow
                .edgesIgnoringSafeArea(.all)
            
            VStack{
                Button {
                    presentationMode.wrappedValue.dismiss()
                } label: {
                    Image(systemName: "xmark")
                }
                
                
            }
            .padding()
            .navigationBarHidden(true)
            
            VStack{
                Spacer()
                Text("kkkkk")
            }
            .frame(maxWidth: .infinity)
            
            
            }
        

            
    }
}

#Preview {
    NavitationDemo()
//    SecondScreenDemo()
}
