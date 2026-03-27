//
//  ChaobanApp.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

@main
struct ChaobanApp: App {
    @State private var userStore = UserStore()
    
    var body: some Scene {
        WindowGroup {
            if userStore.isAuthenticated {
                MainTabView()
                    .environment(userStore)
            } else {
                SignInView()
                    .environment(userStore)
            }
        }
    }
}
