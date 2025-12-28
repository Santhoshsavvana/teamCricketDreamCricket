//
//  headerView.swift
//  TCDC
//
//  Created by inspira  on 19/12/25.
//

import SwiftUI

struct headerView: View {
    var body: some View {
        ZStack{
            RoundedRectangle(cornerRadius: 15)
                .rotation(Angle(degrees: -25))
                .foregroundStyle(Color.blue)
            VStack{
                Text("MyProfile")
                    .fontWeight(.bold)
                        .foregroundStyle(.white)
                        .font(.largeTitle)
                Text("Unified User Profile")
                    .fontWeight(.bold)
                    .foregroundStyle(.white)
                    .font(.title)
            }
            .frame(width: 600, height: 400, alignment:.center)
            
        }
        
    }
}

#Preview {
    headerView()
}
