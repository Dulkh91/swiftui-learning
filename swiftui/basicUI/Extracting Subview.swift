//
//  Extracting Subview.swift
//  basicUI
//
//  Created by ROS DUL on 27/12/25.
//

import SwiftUI

struct Extracting_Subview: View {
    var body: some View {
        ZStack{
            Color.yellow
                .edgesIgnoringSafeArea(.all)
            VStack{
                ExtractedView(myTitle: "Hello Dul")
                ExtractedView(myTitle: "Hello Dinna")
            }
        }
    }
}

#Preview {
    Extracting_Subview()
}

struct ExtractedView: View {
    var myTitle: String
    
    var body: some View {
        VStack{
            Text(myTitle)
                .font(.largeTitle)
                .foregroundColor(Color.white)
                .shadow(radius: 10)
                .frame(maxWidth: .infinity)
                .background(Color.blue)
                .padding()
            
        }
    }
}
