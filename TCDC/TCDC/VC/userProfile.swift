//
//  userProfile.swift
//  TCDC
//
//  Created by inspira  on 19/12/25.
//

import SwiftUI

struct userProfile: View {
    let images = ["one","two","three"]
    let userimages = [["img1","mostruns","santhosh"],
                      ["img2","highest average","santhosh"],
                      ["img3","best bowling figures","santhosh"],
                      ["img4","MVP","santhosh"],
                      ["img5","winner","santhosh"]]
    let columns = [GridItem(.adaptive(minimum: 100),spacing: 10)]
    let overallstats = [GridItem(.adaptive(minimum: 150),spacing: 25)]
    var body: some View {
        NavigationStack{
            HStack{
                ZStack{
                    RoundedRectangle(cornerRadius: 15)
                        .frame(height: 50)
                        .foregroundStyle(.clear)
                        .background(RoundedRectangle(cornerRadius: 20).stroke(style: StrokeStyle(lineWidth: 1)))
                    HStack{
                        Image("img1")
                            .resizable()
                            .aspectRatio(contentMode: .fill)
                            .foregroundStyle(.blue)
                            .frame(width: 30,height: 30)
                            .cornerRadius(15)
                        Text("Santhosh Kumar Savvana")
                    }
                    NavigationLink(destination: headerView()){
                    }
                }
                .padding()
                
                ZStack{
                    NavigationLink(destination: NotificationsVC()){
                        Image(systemName: "bell")
                            .resizable()
                            .frame(width: 25 ,height: 25)
                            .foregroundStyle(.black)
                            .padding(10)
                            .background(RoundedRectangle(cornerRadius: 20).stroke(style: StrokeStyle(lineWidth: 1)))

                        
                    }
                    Spacer()
                }
                .padding()
                Spacer(minLength: 0)
            }
            
            Spacer()
            NavigationStack{
                ScrollView{
                    LazyVGrid(columns: columns,spacing: 16){
                        ForEach(images,id:     \.self){image in
                            NavigationLink(destination: imageview(image: image)){
                                Image(image)
                                    .resizable()
                                    .scaledToFill()
                                    .cornerRadius(10)
                            }
                        }
                        
                    }
                    Text("Weekly Top Performers")
                    LazyVGrid(columns: overallstats, spacing: 10){
                        ForEach(userimages,id: \.self){users in
                            NavigationLink(destination: profileStats(userimg: users[0], userName: users[2])){
                                VStack{
                                    Image(users[0])
                                        .resizable()
                                        .aspectRatio(contentMode: .fill)
                                        .cornerRadius(10)
                                    Text(users[2])
                                        .bold()
                                        .font(.headline)
                                        .foregroundStyle(.gray)
                                    Text(users[1])
                                        .fontWeight(.semibold)
                                        .font(.subheadline)
                                        .foregroundStyle(.gray)
                                }
                                
                            }
                            
                        }
                    }
                }
                .padding()
            }
            
           // bottomBar()
            Spacer()
            
        }
    }
}

#Preview {
    userProfile()
}
struct imageview:View {
    let image : String
    var body: some View {
        Image(image)
            .resizable()
            .aspectRatio(contentMode: .fit)
    }
}
struct bottomBar:View {
    let images = ["home","support","trophy","settings"]
    var body: some View {
        NavigationStack{
            
            HStack(spacing: 45){
                NavigationLink(destination: userProfile()){
                    Image("home")
                        .resizable()
                        .frame(width: 40,height: 40)
                        .aspectRatio(contentMode: .fill)
                }
               
                Image("support")
                    .resizable()
                    .frame(width: 40,height: 40)
                    .aspectRatio(contentMode: .fill)
                Image("trophy")
                    .resizable()
                    .frame(width: 40,height: 40)
                    .aspectRatio(contentMode: .fill)
                
                
                Image("settings")
                    .resizable()
                    .frame(width: 40,height: 40)
                    .aspectRatio(contentMode: .fill)
            }
            .frame(height: 70)
            .offset(y:0)
        }
        
    }
}
