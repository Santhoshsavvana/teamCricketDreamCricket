//
//  profileStats.swift
//  TCDC
//
//  Created by inspira  on 23/12/25.
//

import SwiftUI

struct profileStats: View {
    let userimg:String
    let userName:String
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.gray)
                .frame(width: 370,height: 250)
            VStack{
                HStack{

                    Image(userimg)
                        .resizable()
                        .aspectRatio(contentMode: .fill)
                        .frame(width: 200,height: 200)
                        .cornerRadius(100)
                        .offset(x:15)
                    NavigationStack{
                        NavigationLink(destination:profileStats(userimg: "", userName: "")){
                            Image("settings")
                                .resizable()
                                .aspectRatio(contentMode: .fill)
                                .cornerRadius(10)
                                .frame(width: 20,height: 20)
                                .offset(x:40,y: -80)
                        }
                    }
                }
                Text(userName)
                    .bold()
                    .font(.headline)
                    .foregroundStyle(.black)
                    .offset(y:0)
                
            }
            Spacer()
        }
        Spacer()
    }
    
}

#Preview {
    profileStats(userimg: "person.fill", userName: "santhosh")
}
