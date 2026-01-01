//
//  init&EmumDemo.swift
//  basicUI
//
//  Created by ROS DUL on 19/12/25.
//

import SwiftUI

struct init_EmumDemo: View {
    
    let backgroundColor: Color
    let count: Int
    let title: String
    
//    init( count: Int, title: String) {
//        self.count = count
//        self.title = title
//        
//        if title == "Apple"{
//            self.backgroundColor = Color.pink
//        }else{
//            self.backgroundColor = Color.blue
//        }
//    }
    
    init( count: Int, fruit: Fruits) {
        self.count = count
        
        if fruit == .Apple{
            title = "Apple"
            self.backgroundColor = .purple
        }else{
            self.title = "Water Melon"
            self.backgroundColor = .blue
        }
    }
    
    
    enum Fruits {
        case Apple
        case WaterMelon
    }
    
    var body: some View {
        VStack{
            Text("\(count)")
                .font(.largeTitle)
                .underline()
                .foregroundColor(.white)
            Text(title)
                .foregroundColor(.white)
                .font(.headline)
                
        }
        .frame(width: 120, height: 120)
        .background(backgroundColor)
        .cornerRadius(10)
    }
}

#Preview {
    HStack{
        init_EmumDemo(count: 5, fruit: .WaterMelon)
        init_EmumDemo(count: 4, fruit: .Apple)
        
    }
}
