//
//  joinTeamVC.swift
//  TCDC
//
//  Created by inspira  on 24/12/25.
//

import SwiftUI

struct joinTeamVC: View {
    @State var teamCode: String = ""
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 30)
                .frame(width: 300,height: 200)
                .foregroundColor(Color.teal)
            Form{
                Text("Enter Team code to join")
                HStack{
                    
                    TextField("Team Code", text: $teamCode)
                        .padding()
                        .background(RoundedRectangle(cornerRadius: 20).stroke(style: StrokeStyle(lineWidth: 1)))
                    Button{
                        //action
                    }label: {
                        Image(systemName: "arrow.right.circle")
                            .resizable()
                            .frame(width: 30, height: 30)
                            .foregroundStyle(.pink)
                    }
                }
            }
            
        }
    }
}

#Preview {
    joinTeamVC()
}
