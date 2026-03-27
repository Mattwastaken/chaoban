//
//  HelpCenterView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct HelpCenterView: View {
    @Environment(UserStore.self) private var userStore
    
    var body: some View {
        List {
            NavigationLink(destination: HelpChatView(title: "Help Center", initialMessage: "Hi \(userStore.currentUser?.name ?? "there"), let's get you help. We're going to ask you some questions and then connect you with a member of our team. Can you describe your issue in a few sentences? This will help our team understand what's going on. Please don't include sensitive info like credit card numbers.")) {
                HStack {
                    Image(systemName: "questionmark.circle")
                        .foregroundColor(.blue)
                    Text("Visit the Help Center")
                }
            }
            
            NavigationLink(destination: HelpChatView(title: "Safety Issue", initialMessage: "Hi \(userStore.currentUser?.name ?? "there"), if there's an emergency in progress, let's get you connected with local emergency services now. If you need help from Chaoban, please type the issue you're experiencing. This info helps us get you to the right person faster.")) {
                HStack {
                    Image(systemName: "exclamationmark.shield")
                        .foregroundColor(.red)
                    Text("Get help with a safety issue")
                }
            }
            
            NavigationLink(destination: ReportVendorView()) {
                HStack {
                    Image(systemName: "flag")
                        .foregroundColor(.orange)
                    Text("Report a vendor concern")
                }
            }
            
            NavigationLink(destination: FeedbackView()) {
                HStack {
                    Image(systemName: "text.bubble")
                        .foregroundColor(.green)
                    Text("Give us feedback")
                }
            }
        }
        .navigationTitle("Get help")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        HelpCenterView()
            .environment(UserStore())
    }
}

