//
//  TCDCApp.swift
//  TCDC
//
//  Created by inspira  on 19/12/25.
//

import SwiftUI

@main
struct TCDCApp: App {
    var body: some Scene {
        WindowGroup {
            TabView{
                userProfile()
                    .tabItem {
                        Label("Home",systemImage: "house")
                    }
                teamsVC()
                    .tabItem {
                        Label("Teams",systemImage: "person.3")
                    }
                tournamentVC()
                    .tabItem {
                        Label("Tournaments",systemImage: "trophy")
                    }
                settingsVC()
                    .tabItem {
                        Label("Settings",systemImage: "gear")
                    }
               
            }
        }
    }
}
