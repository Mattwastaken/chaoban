///
//  PrivacySettingsView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct PrivacySettingsView: View {
    @State private var showHomeCity = false
    @State private var showTripType = false
    @State private var showLengthOfStay = true
    @State private var showBookedServices = false
    @State private var readReceipts = true
    @State private var includeInSearchEngines = true
    @State private var showingHelpCenter = false
    
    var body: some View {
        List {
            Section {
                Text("Control how your information is used and shared with others on Chaoban.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            Section {
                Text("Choose what's shared when you write a review. Updating this setting will affect both past and future reviews.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                
                Button(action: { showingHelpCenter = true }) {
                    Text("Learn more")
                        .font(.subheadline)
                        .foregroundColor(.black)
                        .underline()
                }
            }
            
            Section {
                ToggleRow(
                    title: "Show my home city and country",
                    example: "Ex: City and country",
                    isOn: $showHomeCity
                )
                
                ToggleRow(
                    title: "Show my trip type",
                    example: "Ex: Stayed with kids or pets",
                    isOn: $showTripType
                )
                
                ToggleRow(
                    title: "Show my length of stay",
                    example: "Ex: A few nights, about a week, etc.",
                    isOn: $showLengthOfStay
                )
                
                ToggleRow(
                    title: "Show my booked services",
                    example: "Ex: Gourmet brunch or tasting menu",
                    isOn: $showBookedServices
                )
            }
            
            Section("Data privacy") {
                NavigationLink(destination: HelpChatView(title: "Request Data", initialMessage: "Hi, to request your personal data, please describe what information you'd like to access.")) {
                    HStack {
                        Text("Request my personal data")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
                
                NavigationLink(destination: DeleteAccountView()) {
                    HStack {
                        Text("Delete my account")
                        Spacer()
                        Image(systemName: "chevron.right")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                }
            }
        }
        .navigationTitle("Privacy")
        .navigationBarTitleDisplayMode(.large)
        .sheet(isPresented: $showingHelpCenter) {
            HelpCenterView()
        }
    }
}

struct ToggleRow: View {
    let title: String
    let example: String
    @Binding var isOn: Bool
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(title)
                    .font(.body)
                Spacer()
                Toggle("", isOn: $isOn)
                    .labelsHidden()
            }
            Text(example)
                .font(.caption)
                .foregroundColor(.secondary)
        }
    }
}

struct DeleteAccountView: View {
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    Text("Delete Account")
                        .font(.title2)
                        .fontWeight(.bold)
                    
                    Text("Are you sure you want to delete your account? This action cannot be undone.")
                        .font(.body)
                    
                    Button(action: {
                        // Delete account
                    }) {
                        Text("Delete Account")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(12)
                    }
                }
                .padding()
            }
            .navigationTitle("Delete Account")
            .navigationBarTitleDisplayMode(.inline)
        }
    }
}

#Preview {
    NavigationStack {
        PrivacySettingsView()
    }
}

