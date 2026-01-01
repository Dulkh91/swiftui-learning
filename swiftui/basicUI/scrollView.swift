//
//  scrollView.swift
//  basicUI
//
//  Created by ROS DUL on 24/12/25.
//

import SwiftUI

struct scrollView: View {
    var body: some View {
//        ScrollView{
//            VStack{
//                ForEach(1..<5) { index in
//                    Rectangle()
//                        .foregroundColor(Color.pink)
//                        .frame(width: 400,height: 300)
//                }
//            }
//        }
        
        
        
//        ScrollView(showsIndicators: false) {
//            VStack{
//                ForEach(1..<5) { index in
//                    Rectangle()
//                        .foregroundColor(Color.pink)
//                        .frame(width: 400,height: 300)
//                }
//            }
//            
//        }
        
        
        
//        ScrollView(.horizontal,showsIndicators: true) {
//            HStack{
//                ForEach(1..<10){index in
//                    Circle()
//                        .frame(width: 50,height: 50)
//                }
//            }
//            .padding()
//        }
        
        
        
//   vertical and horotal
        
        ScrollView(showsIndicators: false) {
            VStack{
                ForEach(1..<10) { indext in
                    ScrollView(.horizontal,showsIndicators: false) {
                        HStack{
                            ForEach(1..<8) { index in
                                Rectangle()
                                    .cornerRadius(10)
                                    .foregroundColor(Color.white)
                                    .shadow(radius: 10)
                                    .frame(width: 100, height: 100)
                                    .padding(6)
                            }
                    }
                    }
                }
            }
            .padding()
        }
        
        
        
        
    }
}

#Preview {
    scrollView()
}
