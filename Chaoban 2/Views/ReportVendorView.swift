//
//  ReportVendorView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct ReportVendorView: View {
    @State private var currentStep = 1
    @State private var concern = ""
    @State private var hasLink = false
    @State private var listingLink = ""
    @State private var issueDescription = ""
    @State private var whenDidItHappen = ""
    @State private var fullName = ""
    @State private var email = ""
    @State private var showingContentPolicy = false
    @State private var showingPrivacyPolicy = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                if currentStep == 1 {
                    VStack(alignment: .leading, spacing: 16) {
                        Text("What is your concern about?")
                            .font(.title2)
                            .fontWeight(.bold)
                        
                        TextField("Describe your concern", text: $concern, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                            .lineLimit(3...6)
                        
                        Text("Are you having the link to the Chaoban listing for this vendor?")
                            .font(.headline)
                        
                        HStack(spacing: 16) {
                            Button(action: { hasLink = true }) {
                                Text("Yes I have the link to the listing")
                                    .font(.subheadline)
                                    .foregroundColor(hasLink ? .white : .black)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(hasLink ? Color.black : Color(.systemGray6))
                                    .cornerRadius(12)
                            }
                            
                            Button(action: { hasLink = false }) {
                                Text("No I only know the address")
                                    .font(.subheadline)
                                    .foregroundColor(!hasLink ? .white : .black)
                                    .padding()
                                    .frame(maxWidth: .infinity)
                                    .background(!hasLink ? Color.black : Color(.systemGray6))
                                    .cornerRadius(12)
                            }
                        }
                    }
                } else {
                    VStack(alignment: .leading, spacing: 16) {
                        if hasLink {
                            Text("What's the link to the Chaoban listing?")
                                .font(.headline)
                            
                            TextField("Chaoban listing link", text: $listingLink)
                                .textFieldStyle(.roundedBorder)
                        }
                        
                        Text("Let us know about the issue")
                            .font(.headline)
                        
                        Text("We'll send this message to our staff team. We won't include your name or contact info, and we can't send any message that doesn't follow our **content policy**.")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .onTapGesture { location in
                                // Handle tap
                            }
                            .overlay(
                                Button(action: { showingContentPolicy = true }) {
                                    Text("content policy")
                                        .font(.subheadline)
                                        .fontWeight(.bold)
                                        .foregroundColor(.clear)
                                }
                            )
                        
                        TextField("Describe the issue", text: $issueDescription, axis: .vertical)
                            .textFieldStyle(.roundedBorder)
                            .lineLimit(3...6)
                        
                        TextField("When did this issue take place?", text: $whenDidItHappen)
                            .textFieldStyle(.roundedBorder)
                        
                        Text("Your contact details")
                            .font(.headline)
                        
                        TextField("Full name", text: $fullName)
                            .textFieldStyle(.roundedBorder)
                        
                        TextField("Email", text: $email)
                            .textFieldStyle(.roundedBorder)
                            .keyboardType(.emailAddress)
                            .autocapitalization(.none)
                        
                        Text("We process all personal data in line with our **privacy policy**.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .overlay(
                                Button(action: { showingPrivacyPolicy = true }) {
                                    Text("privacy policy")
                                        .font(.caption)
                                        .fontWeight(.bold)
                                        .foregroundColor(.clear)
                                }
                            )
                    }
                }
            }
            .padding()
        }
        .navigationTitle("Report a concern")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                if currentStep == 2 {
                    Button("< Back") {
                        currentStep = 1
                    }
                    .foregroundColor(.black)
                }
            }
            
            ToolbarItem(placement: .principal) {
                Text("\(currentStep)/2")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
            
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Submit") {
                    if currentStep == 1 {
                        currentStep = 2
                    } else {
                        // Submit report
                    }
                }
                .fontWeight(.semibold)
                .foregroundColor(canSubmit ? .white : .gray)
                .padding(.horizontal, 16)
                .padding(.vertical, 8)
                .background(canSubmit ? Color.black : Color(.systemGray5))
                .cornerRadius(8)
                .disabled(!canSubmit)
            }
        }
        .sheet(isPresented: $showingContentPolicy) {
            ContentPolicyView()
        }
        .sheet(isPresented: $showingPrivacyPolicy) {
            PrivacyPolicyView()
        }
    }
    
    private var canSubmit: Bool {
        if currentStep == 1 {
            return !concern.isEmpty
        } else {
            return !issueDescription.isEmpty && !fullName.isEmpty && !email.isEmpty
        }
    }
}

struct ContentPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                Text("Content Policy content goes here...")
                    .padding()
            }
            .navigationTitle("Content Policy")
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
        ReportVendorView()
    }
}

