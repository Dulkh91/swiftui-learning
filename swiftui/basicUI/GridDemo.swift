//
//  GridDemo.swift
//  basicUI
//
//  Created by ROS DUL on 25/12/25.
//

import SwiftUI

struct GridDemo: View {
    let columns = [GridItem(.adaptive(minimum:100),spacing: 10)]
    
    let rows = [
        GridItem(.fixed(100)),
        GridItem(.fixed(100))
    ]
    
    var body: some View {
        ScrollView{
            //        New tech
            Grid{
                GridRow {
                    Text("ឈ្មោះ")
                        .gridColumnAlignment(.leading)
                    Text("អាយុ")
                }
                .font(.headline)
                .gridCellUnsizedAxes(.horizontal)
                
                Divider()
                
                ForEach(people) { person in
                    GridRow {
                        Text("\(person.name)")
                        Text("\(person.age)")
                        
                    }
                    .padding(.vertical, 4)
                }
            }
            .padding()
            
            
            //     H
            ScrollView (.horizontal){
                LazyHGrid(rows: rows) {
                        ForEach(1...20, id: \.self) { number in
                            Text("Index \(number)")
                                .frame(width: 150,height: 100)
                                .background(Color.green)
                                .cornerRadius(15)
                        }
                    
                }
                
            }
            
            //   V
            
            Divider()
            
            ScrollView {
                LazyVGrid(columns: columns, pinnedViews: .sectionHeaders) {
                    Section {
                        ForEach(1...20, id: \.self) { index in
                            Text("\(index)")
                                .frame(width: 100, height: 100, alignment: .center)
                                .background(Color.pink.opacity(0.8))
                                .cornerRadius(15)
                            
                        }
                    } header: {
                        Text("Vertical Learning")
                            .frame(maxWidth: .infinity, alignment: .leading)
                            .foregroundColor(Color.blue)
                            .font(.title)
                            .padding()
                    }
                    

                }
            }
        }
        
        
    }
}



#Preview {
    GridDemo()
}


struct Person: Identifiable{
    let id = UUID()
    let name: String
    let age: Int
}
let people = [
    Person(name: "រស់ ឌុល", age: 34),
    Person(name: "បញ្ញា", age: 9),
    Person(name: "ទា", age: 40)
]
