//
//  ContentView.swift
//  TCDC
//
//  Created by inspira  on 19/12/25.
//

import SwiftUI

struct ContentView: View {
    @State private var userName = ""
    @State private var pwd = ""
    
    var body: some View {
        headerView()
        Form{
            TextField("User Name", text: $userName)
            SecureField("Password", text: $pwd)
            Button("SIGNIN"){
print("WElome")
            }
        }
        HStack{
            Text("New user? ")
            Button("SignUp"){
                print("HI")
            }
        }
        Spacer()
       
    }
   
}

#Preview {
    ContentView()
}
