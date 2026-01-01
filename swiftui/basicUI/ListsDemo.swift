//
//  ListsDemo.swift
//  basicUI
//
//  Created by ROS DUL on 29/12/25.
//

import SwiftUI

struct ListsDemo: View {
    @State var fruits = ["apple", "banana","coconate","bango"]
    
    var body: some View {
        NavigationView {
            List {
                Section(header: Text("Fruits")) {
                    ForEach(fruits, id: \.self) { fruit in
                        Text("\(fruit)".capitalized)
                    }
                    
                   
                    
//                    .onDelete { IndexSet in
//                        delete(delete: IndexSet)
//                    }
                    
                    .onDelete(perform: delete)
                    .onMove(perform: move)
                    
                    
                    
                }
            }
            .navigationTitle("glogry list".capitalized)
            .navigationBarItems(leading: EditButton())
//            .toolbar {
//                EditButton()
//            }
           
           
        }
        
    }
    
    
    func delete(delete: IndexSet){
        fruits.remove(atOffsets: delete)
    }
    func move(indics: IndexSet, newOffSet: Int){
        fruits.move(fromOffsets: indics, toOffset: newOffSet)
    }
}


#Preview {
    ListsDemo()
}
