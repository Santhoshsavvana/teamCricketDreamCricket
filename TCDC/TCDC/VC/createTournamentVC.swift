//
//  createTournamentVC.swift
//  TCDC
//
//  Created by inspira  on 24/12/25.
//

import SwiftUI

struct createTournamentVC: View {
    @State var TournamentName: String = ""
    @State var teamsCount : Int = 2
    @State var startDate = Date()
    
    var body: some View {
        let format = ["t20","One-day","Test"]
        let noOfTeams: [Int] = [2,3,4,5,6,7,8,9,10]
        Text("Create your Tournament")
        
        VStack{
            Form{
                TextField("Tournament Name", text: $TournamentName)
                TextField("venue", text: $TournamentName)
                TextField("Organizers", text: $TournamentName)

                DatePicker("Start Date", selection: $startDate)
                    .datePickerStyle(.compact)
                DatePicker("End Date", selection: $startDate)
                    .datePickerStyle(.compact)
                Picker("Choose Format", selection: $TournamentName){
                    ForEach(format, id: \.self){ format in
                        Text(format)
                    }
                }
                Picker("No of Teams", selection: $teamsCount){
                    ForEach(noOfTeams, id: \.self){ teamcount in
                        Text("\(teamcount)")
                    }
                }
                Button{
                }label: {
                    Text("Create Tournament")
                        .foregroundStyle(.pink)
                        .cornerRadius(3)
                        .padding()
                    
                }
                Spacer()
            }
        }
    }
}

#Preview {
    createTournamentVC()
}
