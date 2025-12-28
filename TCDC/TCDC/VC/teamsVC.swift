//
//  teamsVC.swift
//  TCDC
//
//  Created by inspira  on 23/12/25.
//

import SwiftUI

struct teamsVC: View {
    @State var model = createTeamModel()
    var body: some View {
        NavigationStack{
            HStack{
                NavigationLink(destination: joinTeamVC()){
                    Text("Join Team")
                        .bold()
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.cyan)
                }
                NavigationLink(destination: createTeamVC()){
                    Text("Create Team")
                        .bold()
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.pink)
                    
                }
            }
        }
      
       
    }
}

#Preview {
    teamsVC()
}
