//
//  ImageAdd.swift
//  basicUI
//
//  Created by ROS DUL on 17/12/25.
//

import SwiftUI

struct ImageAdd: View {
    var body: some View {
        Image("dulImage")
            .resizable()
//            .aspectRatio(contentMode: .fill)
//            .scaledToFill()
            .scaledToFit()
            .frame(width: 300, height: 400)
            .cornerRadius(150)
            
    }
}

#Preview {
    ImageAdd()
}
