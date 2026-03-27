//
//  AccountCreationView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct AccountCreationView: View {
    let email: String
    @Environment(UserStore.self) private var userStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var username = ""
    @State private var firstName = ""
    @State private var lastName = ""
    @State private var phoneNumber = ""
    @State private var selectedCountry = "US"
    @State private var birthDate = Date()
    @State private var acceptTerms = false
    @State private var acceptPrivacy = false
    @State private var showingTerms = false
    @State private var showingPrivacy = false
    @State private var usernameError = ""
    @State private var showingUsernameError = false
    
    // Simulated taken usernames (in real app, this would check a server)
    private let takenUsernames = ["admin", "user", "test"]
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Account Information") {
                    VStack(alignment: .leading, spacing: 4) {
                        TextField("Username", text: $username)
                            .autocapitalization(.none)
                            .autocorrectionDisabled()
                            .onChange(of: username) { _, newValue in
                                checkUsernameAvailability(newValue)
                            }
                        
                        if !usernameError.isEmpty {
                            Text(usernameError)
                                .font(.caption)
                                .foregroundColor(.red)
                        }
                    }
                    
                    TextField("First Name", text: $firstName)
                    TextField("Last Name", text: $lastName)
                    
                    Text("Email: \(email)")
                        .foregroundColor(.secondary)
                }
                
                Section("Contact Information") {
                    HStack {
                        Menu {
                            ForEach(["US", "TH", "UK", "CA", "AU"], id: \.self) { country in
                                Button(country) {
                                    selectedCountry = country
                                }
                            }
                        } label: {
                            Text(selectedCountry)
                                .frame(width: 60)
                        }
                        
                        TextField("Phone Number", text: $phoneNumber)
                            .keyboardType(.phonePad)
                    }
                }
                
                Section("Date of Birth") {
                    DatePicker("Birth Date", selection: $birthDate, displayedComponents: .date)
                }
                
                Section {
                    Toggle(isOn: $acceptTerms) {
                        HStack {
                            Text("I accept the")
                            Button(action: { showingTerms = true }) {
                                Text("Terms of Service")
                                    .underline()
                            }
                        }
                    }
                    
                    Toggle(isOn: $acceptPrivacy) {
                        HStack {
                            Text("I accept the")
                            Button(action: { showingPrivacy = true }) {
                                Text("Privacy Policy")
                                    .underline()
                            }
                        }
                    }
                }
                
                Section {
                    Button(action: createAccount) {
                        HStack {
                            Spacer()
                            Text("Create Account")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!canCreateAccount)
                }
            }
            .navigationTitle("Create Account")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
            }
            .sheet(isPresented: $showingTerms) {
                TermsOfServiceView()
            }
            .sheet(isPresented: $showingPrivacy) {
                PrivacyPolicyView()
            }
            .alert("Username Unavailable", isPresented: $showingUsernameError) {
                Button("OK") { }
            } message: {
                Text("This username is already taken. Please choose another.")
            }
        }
    }
    
    private var canCreateAccount: Bool {
        !username.isEmpty &&
        !firstName.isEmpty &&
        !lastName.isEmpty &&
        !phoneNumber.isEmpty &&
        acceptTerms &&
        acceptPrivacy &&
        usernameError.isEmpty
    }
    
    private func checkUsernameAvailability(_ username: String) {
        if username.isEmpty {
            usernameError = ""
            return
        }
        
        if takenUsernames.contains(username.lowercased()) {
            usernameError = "Username is not available"
            showingUsernameError = true
        } else {
            usernameError = ""
        }
    }
    
    private func createAccount() {
        let fullName = "\(firstName) \(lastName)".trimmingCharacters(in: .whitespaces)
        userStore.signIn(name: fullName.isEmpty ? username : fullName, email: email)
        dismiss()
    }
}

#Preview {
    AccountCreationView(email: "test@example.com")
        .environment(UserStore())
}

