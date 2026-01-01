//
//  SafeArea.swift
//  basicUI
//
//  Created by ROS DUL on 26/12/25.
//

import SwiftUI

struct SafeArea: View {
    var body: some View {
        ScrollView{
            Text("Hello Safe Area")
                .frame(alignment: .leading)
            ForEach(1..<15){index in
                Rectangle()
                    .frame(height: 150)
                    .foregroundColor(Color.white)
                    .shadow(radius: 5)
            }
        
        }
        .background(
            Color.red
        )
    }
}

#Preview {
    SafeArea()
}
