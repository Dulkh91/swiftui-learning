//
//  Top-up Sheet.swift
//  basicUI
//
//  Created by ROS DUL on 28/12/25.
//

import SwiftUI

struct Top_up_Sheet: View {
    @State private var isSheet: Bool = false
    var body: some View {
        ZStack{
            Color.mint
                .edgesIgnoringSafeArea(.all)
            VStack{
                Button {
                    isSheet.toggle()
                } label: {
                    Text("Top-up Sheet")
                        .foregroundColor(Color.mint)
                        .font(.headline)
                        .padding()
                        .background()
                        .cornerRadius(20)
                }
                
                .fullScreenCover(isPresented: $isSheet) {
//                    DO NOT ADD CONDITIONAL LOGICAL
                    SecondScreen()
                }
                
//                .sheet(isPresented: $isSheet) {
//                    SecondScreen()
//                }

            }
        }
        
    }
}


struct SecondScreen: View{
    @Environment(\.presentationMode) var presentationMode 
    var body: some View{
        ZStack(alignment: .topTrailing){
            Color.yellow
                .edgesIgnoringSafeArea(.all)
            
            Button {
                presentationMode.wrappedValue.dismiss()
            } label: {
                Image(systemName: "xmark")
                    .foregroundColor(.white)
                    .padding()
                    .font(.title)
            }
            
        }
    }
    
    
}


#Preview {
    Top_up_Sheet()
//    SecondScreen()
}
