//
//  tournamentVC.swift
//  TCDC
//
//  Created by inspira  on 23/12/25.
//

import SwiftUI

struct tournamentVC: View {
    var body: some View {
        NavigationStack{
            HStack{
                NavigationLink(destination: joinTeamVC()){
                    Text("Join Tournament")
                        .bold()
                        .foregroundStyle(.white)
                        .padding()
                        .background(Color.cyan)
                }
                NavigationLink(destination: createTournamentVC()){
                    Text("Create Tournament")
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
    tournamentVC()
}
