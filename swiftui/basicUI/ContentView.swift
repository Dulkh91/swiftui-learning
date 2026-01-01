//
//  ContentView.swift
//  basicUI
//
//  Created by ROS DUL on 16/12/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack {
            Image(systemName: "globe")
                .imageScale(.large)
                .foregroundStyle(.tint)
            Text("Hello, ឌុល!")
                .font(.largeTitle)
                .foregroundColor(Color.red)
            
                
                
        }
        .padding()
    }
}

#Preview {
    ContentView()
}
