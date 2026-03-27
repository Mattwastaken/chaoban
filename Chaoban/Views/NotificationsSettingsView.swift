//
//  NotificationsSettingsView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct NotificationsSettingsView: View {
    @State private var accountActivityEmail = true
    @State private var accountActivityPush = true
    @State private var accountActivitySMS = false
    @State private var guestPoliciesEmail = true
    @State private var guestPoliciesPush = true
    @State private var guestPoliciesSMS = false
    @State private var showingAccountActivityEdit = false
    @State private var showingGuestPoliciesEdit = false
    @State private var inspirationEmail = true
    @State private var inspirationPush = true
    @State private var inspirationSMS = false
    @State private var showingInspirationEdit = false
    
    var body: some View {
        List {
            Section {
                Text("Confirm your booking and account activity, and learn about important Chaoban policies.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Section {
                HStack {
                    Text("Account activity")
                    Spacer()
                    Button("Edit") {
                        showingAccountActivityEdit = true
                    }
                    .foregroundColor(.black)
                }
                
                HStack {
                    Text("Guest policies")
                    Spacer()
                    Button("Edit") {
                        showingGuestPoliciesEdit = true
                    }
                    .foregroundColor(.black)
                }
            }
            
            Section {
                Text("Inspire your next food trip with personalized recommendations and special offers.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Section {
                HStack {
                    Text("Inspiration and offers")
                    Spacer()
                    Button("Edit") {
                        showingInspirationEdit = true
                    }
                    .foregroundColor(.black)
                }
            }
        }
        .navigationTitle("Notifications")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showingAccountActivityEdit) {
            NotificationEditView(
                title: "Account activity",
                email: $accountActivityEmail,
                push: $accountActivityPush,
                sms: $accountActivitySMS
            )
        }
        .sheet(isPresented: $showingGuestPoliciesEdit) {
            NotificationEditView(
                title: "Guest policies",
                email: $guestPoliciesEmail,
                push: $guestPoliciesPush,
                sms: $guestPoliciesSMS
            )
        }
        .sheet(isPresented: $showingInspirationEdit) {
            NotificationEditView(
                title: "Inspiration and offers",
                email: $inspirationEmail,
                push: $inspirationPush,
                sms: $inspirationSMS
            )
        }
    }
}

struct NotificationEditView: View {
    let title: String
    @Binding var email: Bool
    @Binding var push: Bool
    @Binding var sms: Bool
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            List {
                Toggle("Email", isOn: $email)
                Toggle("Push notifications", isOn: $push)
                Toggle("SMS", isOn: $sms)
            }
            .navigationTitle(title)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    NavigationStack {
        NotificationsSettingsView()
    }
}

