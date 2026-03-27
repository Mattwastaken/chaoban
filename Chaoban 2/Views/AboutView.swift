//
//  AboutView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct AboutView: View {
    @Environment(UserStore.self) private var userStore
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("This app helps you discover local Thai food stalls and small vendors that are often missed by mainstream platforms. Using location-based search, you can find nearby vendors, explore their menus, read community reviews, and learn the stories behind the food and the people who make it.")
                    .font(.body)
                    .lineSpacing(4)
                
                Text("The app is community-driven. Users can contribute by reviewing vendors and submitting new stalls with basic information and photos. All submissions are reviewed before being published to ensure accuracy and quality.")
                    .font(.body)
                    .lineSpacing(4)
                
                if let user = userStore.currentUser {
                    Divider()
                    
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Account Information")
                            .font(.headline)
                        
                        Text("User: \(user.name)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                        
                        Text("Joined: \(user.joinedDate, style: .date)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                }
            }
            .padding()
        }
        .navigationTitle("About")
        .navigationBarTitleDisplayMode(.large)
    }
}

#Preview {
    NavigationStack {
        AboutView()
            .environment(UserStore())
    }
}

