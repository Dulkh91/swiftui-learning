//
//  IconSystemDemo.swift
//  basicUI
//
//  Created by ROS DUL on 17/12/25.
//

import SwiftUI

struct IconSystemDemo: View {
    var body: some View {
        Image(systemName: "person.badge.plus")
            .renderingMode(Image.TemplateRenderingMode.original)
//            .resizable()
            .aspectRatio(contentMode: .fill)
//            .font(.system(size: 100))
            .font(.largeTitle)
//            .foregroundColor(Color.red)
//            .frame(width: 300, height: 300)
//            .clipped()
        
    }
}

#Preview {
    IconSystemDemo()
}
