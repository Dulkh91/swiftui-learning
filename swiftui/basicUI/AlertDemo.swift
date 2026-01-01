//
//  AlertDemo.swift
//  basicUI
//
//  Created by ROS DUL on 31/12/25.
//

import SwiftUI

struct AlertDemo: View {
    @State private var alertBtn: Bool = false
    @State private var backgroundColorAlert: Color = .yellow
    @State private var alertType: TypeAlert? = nil
    
    enum TypeAlert {
        case Erro
        case Success
    }
    
    var body: some View {
        ZStack{
            backgroundColorAlert
                .edgesIgnoringSafeArea(.all)
            
            VStack(){
                Button("Button1"){
                    alertType = .Erro
                    alertBtn.toggle()
                }
                
                Button("Button1"){
                    alertType = .Success
                    alertBtn.toggle()
                }
                
                .padding()
            }
            
            
            .alert(isPresented: $alertBtn) {
                getAlert()
            }
            
        }
        
        
    }
    func getAlert()->Alert{
        switch alertType {
        case .Erro:
            return Alert(title: Text("There was an error!"))
        case .Success:
            return Alert(title: Text("There was success!"),
                     message: nil,
                     dismissButton: .default(Text("OK"), action: {
                backgroundColorAlert = .pink
            })
            )
        default:
            return Alert(title: Text("Error!"))
        }
    }
}

#Preview {
    AlertDemo()
}
