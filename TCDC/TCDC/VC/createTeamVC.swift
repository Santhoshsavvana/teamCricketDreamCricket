//
//  createTeamVC.swift
//  TCDC
//
//  Created by inspira  on 24/12/25.
//

import SwiftUI

struct createTeamVC: View {
    @State var TeamName: String = ""
    var body: some View {
        Text("Create your team")
        VStack{
            Form{
                TextField("TeamName", text: $TeamName)
                TextField("Team Slogan", text: $TeamName)
                Button{
                    
                }label: {
                    Text("Create Team")
                        .foregroundStyle(.pink)
                        .cornerRadius(10)
                        .padding()
                }
            }
        }
    }
}

#Preview {
    createTeamVC()
}
