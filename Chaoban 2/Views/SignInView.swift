//
//  SignInView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import AuthenticationServices

struct SignInView: View {
    @Environment(UserStore.self) private var userStore
    @State private var isSignIn = true
    @State private var email = ""
    @State private var showingTerms = false
    @State private var showingPrivacy = false
    @State private var showingAccountCreation = false
    @State private var isValidEmail = false
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 32) {
                Spacer()
                
                // Welcome Message
                VStack(spacing: 8) {
                    Text("Welcome to Chaoban Eats!")
                        .font(.system(size: 32, weight: .bold))
                        .multilineTextAlignment(.center)
                }
                .padding(.horizontal)
                
                // Sign In / Sign Up Toggle
                HStack(spacing: 0) {
                    Button(action: { isSignIn = true }) {
                        Text("Sign In")
                            .font(.headline)
                            .foregroundColor(isSignIn ? .black : .secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(isSignIn ? Color(.systemGray6) : Color.clear)
                    }
                    
                    Button(action: { isSignIn = false }) {
                        Text("Sign Up")
                            .font(.headline)
                            .foregroundColor(!isSignIn ? .black : .secondary)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 12)
                            .background(!isSignIn ? Color(.systemGray6) : Color.clear)
                    }
                }
                .background(Color(.systemGray5))
                .cornerRadius(8)
                .padding(.horizontal)
                
                // Email Input Section
                VStack(spacing: 16) {
                    Text(isSignIn ? "Sign in to your account" : "Create an account")
                        .font(.headline)
                    
                    Text(isSignIn ? "Enter your email to sign in" : "Enter your email to sign up for this app :)")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    TextField("email@domain.com", text: $email)
                        .textFieldStyle(.roundedBorder)
                        .keyboardType(.emailAddress)
                        .autocapitalization(.none)
                        .onChange(of: email) { _, newValue in
                            isValidEmail = isValidEmailFormat(newValue)
                        }
                        .padding(.horizontal)
                    
                    Button(action: {
                        if isValidEmail {
                            if isSignIn {
                                // Sign in
                                userStore.signIn(name: "User", email: email)
                            } else {
                                // Show account creation
                                showingAccountCreation = true
                            }
                        }
                    }) {
                        Text(isSignIn ? "Sign In" : "Continue")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(isValidEmail ? Color.black : Color.gray)
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .disabled(!isValidEmail)
                }
                
                // Separator
                HStack {
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 1)
                    Text("or")
                        .foregroundColor(.secondary)
                        .padding(.horizontal)
                    Rectangle()
                        .fill(Color.gray.opacity(0.3))
                        .frame(height: 1)
                }
                .padding(.horizontal)
                
                // Social Sign In
                VStack(spacing: 12) {
                    SignInWithAppleButton(
                        onRequest: { request in
                            request.requestedScopes = [.fullName, .email]
                        },
                        onCompletion: { result in
                            switch result {
                            case .success(let authResults):
                                switch authResults.credential {
                                case let appleIDCredential as ASAuthorizationAppleIDCredential:
                                    let fullName = appleIDCredential.fullName
                                    let name = [fullName?.givenName, fullName?.familyName]
                                        .compactMap { $0 }
                                        .joined(separator: " ")
                                    let email = appleIDCredential.email ?? "user@icloud.com"
                                    userStore.signIn(name: name.isEmpty ? "Apple User" : name, email: email)
                                default:
                                    break
                                }
                            case .failure(let error):
                                print("Apple Sign In failed: \(error.localizedDescription)")
                            }
                        }
                    )
                    .frame(height: 50)
                    .cornerRadius(12)
                    .padding(.horizontal)
                    
                    Button(action: {
                        // Google sign in - would integrate with Google Sign In SDK
                        userStore.signIn(name: "Google User", email: "user@gmail.com")
                    }) {
                        HStack {
                            Image(systemName: "globe")
                                .foregroundColor(.blue)
                            Text("Continue with Google")
                                .foregroundColor(.primary)
                        }
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color(.systemGray6))
                        .cornerRadius(12)
                    }
                    .padding(.horizontal)
                }
                
                // Terms and Privacy
                VStack(spacing: 4) {
                    Text("By clicking continue, you agree to our")
                        .font(.caption)
                        .foregroundColor(.secondary)
                    
                    HStack(spacing: 4) {
                        Button(action: { showingTerms = true }) {
                            Text("Terms of Service")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                                .underline()
                        }
                        
                        Text("and")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Button(action: { showingPrivacy = true }) {
                            Text("Privacy Policy")
                                .font(.caption)
                                .fontWeight(.bold)
                                .foregroundColor(.black)
                                .underline()
                        }
                    }
                }
                .multilineTextAlignment(.center)
                .padding(.horizontal)
                
                Spacer()
            }
            .navigationBarTitleDisplayMode(.inline)
            .sheet(isPresented: $showingTerms) {
                TermsOfServiceView()
            }
            .sheet(isPresented: $showingPrivacy) {
                PrivacyPolicyView()
            }
            .sheet(isPresented: $showingAccountCreation) {
                AccountCreationView(email: email)
                    .environment(userStore)
            }
        }
    }
    
    private func isValidEmailFormat(_ email: String) -> Bool {
        let emailRegex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        let emailPredicate = NSPredicate(format:"SELF MATCHES %@", emailRegex)
        return emailPredicate.evaluate(with: email)
    }
}

#Preview {
    SignInView()
        .environment(UserStore())
}
