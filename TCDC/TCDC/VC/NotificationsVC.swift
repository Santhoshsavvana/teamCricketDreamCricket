//
//  NotificationsVC.swift
//  TCDC
//
//  Created by inspira  on 23/12/25.
//

import SwiftUI

struct NotificationsVC: View {
    var body: some View {
        VStack{
            Image(systemName: "envelope.open")
                .resizable()
                .aspectRatio(contentMode: .fill)
                .frame(width: 40,height: 40)
            Text("notifications shown here about your match updates and other")
        }
        .padding()
//        Spacer()
    }
}

#Preview {
    NotificationsVC()
}
