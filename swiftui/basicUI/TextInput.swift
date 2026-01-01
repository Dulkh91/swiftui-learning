//
//  TextInput.swift
//  basicUI
//
//  Created by ROS DUL on 16/12/25.
//

import SwiftUI

struct TextInput: View {
    var body: some View {
        Text("Hello Dul learn swift every day only but I love swift and want to be ios developer and then get money alot ")
//            .bold()
//            .underline(true, pattern: .dash, color: .gray )
//            .strikethrough()
//            .font(.system(size: 32, weight: .bold , design: .serif))
        
            .multilineTextAlignment(.trailing)
            .kerning(1)
    }
}

#Preview {
    TextInput()
}
