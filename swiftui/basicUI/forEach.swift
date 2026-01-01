//
//  forEach.swift
//  basicUI
//
//  Created by ROS DUL on 24/12/25.
//

import SwiftUI

struct forEach: View {
    let data: [String] = ["Hello", "Hi", "Learning Swift"]
    
    var body: some View {
        VStack{
            VStack{
                ForEach(data.indices, id:  \.self){ index in
                   Text("\(data[index])")
                    
                        .padding()
                        .background(Color.orange)
                        .cornerRadius(10)
                }
            }
            List{
                ForEach(Array(data.enumerated()), id: \.offset ){ index, data in
                    Text("\(data)")
                        .padding(5)
                }
            }
        }
    }
}

#Preview {
    forEach()
}
