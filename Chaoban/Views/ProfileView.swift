//
//  ProfileView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import PhotosUI

struct ProfileView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(UserStore.self) private var userStore
    @Environment(LocationManager.self) private var locationManager
    @State private var showingImagePicker = false
    @State private var showingCamera = false
    @State private var selectedPhoto: PhotosPickerItem?
    @State private var showingEditName = false
    @State private var showingEditBio = false
    @State private var editedName = ""
    @State private var editedBio = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Profile Header
                    VStack(spacing: 16) {
                        // Avatar with tap to change
                        Button(action: {
                            showingImagePicker = true
                        }) {
                            if let user = userStore.currentUser,
                               let imageData = user.profileImage,
                               let uiImage = UIImage(data: imageData) {
                                Image(uiImage: uiImage)
                                    .resizable()
                                    .scaledToFill()
                                    .frame(width: 100, height: 100)
                                    .clipShape(Circle())
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black, lineWidth: 2)
                                    )
                            } else {
                                Circle()
                                    .fill(Color(.systemGray5))
                                    .frame(width: 100, height: 100)
                                    .overlay(
                                        Text(String((userStore.currentUser?.name.prefix(1) ?? "U").uppercased()))
                                            .font(.system(size: 40, weight: .bold))
                                            .foregroundColor(.black)
                                    )
                                    .overlay(
                                        Circle()
                                            .stroke(Color.black, lineWidth: 2)
                                    )
                            }
                        }
                        
                        VStack(spacing: 8) {
                            HStack(spacing: 8) {
                                Text(userStore.currentUser?.name ?? "User")
                                    .font(.title2)
                                    .fontWeight(.bold)
                                    .id(userStore.currentUser?.name ?? "User") // Force refresh
                                
                                Button(action: {
                                    editedName = userStore.currentUser?.name ?? ""
                                    showingEditName = true
                                }) {
                                    Image(systemName: "pencil")
                                        .font(.caption)
                                        .foregroundColor(.black)
                                }
                            }
                            
                            HStack(spacing: 8) {
                                Text(userStore.currentUser?.bio ?? "Discovering local gems")
                                    .font(.subheadline)
                                    .foregroundColor(.secondary)
                                    .id(userStore.currentUser?.bio ?? "Discovering local gems") // Force refresh
                                
                                Button(action: {
                                    editedBio = userStore.currentUser?.bio ?? ""
                                    showingEditBio = true
                                }) {
                                    Image(systemName: "pencil")
                                        .font(.caption)
                                        .foregroundColor(.black)
                                }
                            }
                        }
                    }
                    .padding(.top)
                    .padding(.bottom, 8)
                    
                    // Stats Cards
                    HStack(spacing: 16) {
                        StatCard(
                            icon: "star.fill",
                            title: "Reviews",
                            value: "\(vendorStore.reviews.filter { $0.userId == userStore.currentUser?.id.uuidString ?? "" }.count)",
                            color: .yellow
                        )
                        
                        StatCard(
                            icon: "plus.circle.fill",
                            title: "Submissions",
                            value: "\(vendorStore.submissions.count)",
                            color: .blue
                        )
                        
                        StatCard(
                            icon: "heart.fill",
                            title: "Favorites",
                            value: "\(userStore.currentUser?.favoriteVendors.count ?? 0)",
                            color: .red
                        )
                    }
                    .padding(.horizontal)
                    
                    // Quick Actions
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Quick Actions")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 12) {
                            NavigationLink(destination: SubmitVendorView()) {
                                ActionRow(
                                    icon: "plus.circle",
                                    title: "Submit New Vendor",
                                    color: .blue
                                )
                            }
                            .buttonStyle(.plain)
                            
                            NavigationLink(destination: FavoritesView()
                                .environment(vendorStore)
                            ) {
                                ActionRow(
                                    icon: "heart",
                                    title: "My Favorites",
                                    color: .red
                                )
                            }
                            .buttonStyle(.plain)
                            
                            NavigationLink(destination: RecentActivityView()
                                .environment(vendorStore)
                            ) {
                                ActionRow(
                                    icon: "clock",
                                    title: "Recent Activity",
                                    color: .green
                                )
                            }
                            .buttonStyle(.plain)
                            
                            NavigationLink(destination: HelpCenterView()) {
                                ActionRow(
                                    icon: "questionmark.circle",
                                    title: "Get help",
                                    color: .orange
                                )
                            }
                            .buttonStyle(.plain)
                        }
                        .padding(.horizontal)
                    }
                    .padding(.top, 8)
                    
                    // Settings Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Settings")
                            .font(.headline)
                            .padding(.horizontal)
                        
                        VStack(spacing: 0) {
                            NavigationLink(destination: NotificationsSettingsView()) {
                                SettingsRow(
                                    icon: "bell",
                                    title: "Notifications",
                                    color: .blue
                                )
                            }
                            .buttonStyle(.plain)
                            
                            Divider()
                                .padding(.leading, 60)
                            
                            NavigationLink(destination: PrivacySettingsView()
                                .environment(userStore)
                            ) {
                                SettingsRow(
                                    icon: "lock.shield",
                                    title: "Privacy",
                                    color: .green
                                )
                            }
                            .buttonStyle(.plain)
                            
                            Divider()
                                .padding(.leading, 60)
                            
                            NavigationLink(destination: HelpCenterView()
                                .environment(userStore)
                            ) {
                                SettingsRow(
                                    icon: "questionmark.circle",
                                    title: "Help & Support",
                                    color: .orange
                                )
                            }
                            .buttonStyle(.plain)
                            
                            Divider()
                                .padding(.leading, 60)
                            
                            NavigationLink(destination: AboutView()
                                .environment(userStore)
                            ) {
                                SettingsRow(
                                    icon: "info.circle",
                                    title: "About",
                                    color: .gray
                                )
                            }
                            .buttonStyle(.plain)
                        }
                        .background(Color(.systemBackground))
                        .cornerRadius(12)
                        .padding(.horizontal)
                    }
                    .padding(.top, 8)
                    
                    // Log Out Button
                    Button(action: {
                        userStore.signOut()
                    }) {
                        Text("Log out")
                            .font(.headline)
                            .foregroundColor(.red)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                    }
                    .padding(.horizontal)
                    .padding(.top, 8)
                    .onChange(of: userStore.isAuthenticated) { _, isAuthenticated in
                        // Navigation is handled by ChaobanApp based on authentication state
                    }
                    
                    // App Info
                    VStack(spacing: 8) {
                        Text("Chaoban")
                            .font(.headline)
                        Text("Version 1.0")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.vertical, 20)
                }
                .padding(.bottom, 40)
            }
            .navigationTitle("Profile")
            .navigationBarTitleDisplayMode(.large)
            .photosPicker(isPresented: $showingImagePicker, selection: $selectedPhoto, matching: .images)
            .onChange(of: selectedPhoto) { _, newItem in
                Task {
                    if let data = try? await newItem?.loadTransferable(type: Data.self),
                       var user = userStore.currentUser {
                        user.profileImage = data
                        userStore.currentUser = user
                    }
                }
            }
            .sheet(isPresented: $showingEditName) {
                EditNameView(name: $editedName, isPresented: $showingEditName)
                    .environment(userStore)
                    .onDisappear {
                        // Refresh the displayed name after editing
                        if let user = userStore.currentUser {
                            editedName = user.name
                        }
                    }
            }
            .sheet(isPresented: $showingEditBio) {
                EditBioView(bio: $editedBio, isPresented: $showingEditBio)
                    .environment(userStore)
                    .onDisappear {
                        // Refresh the displayed bio after editing
                        if let user = userStore.currentUser {
                            editedBio = user.bio
                        }
                    }
            }
        }
    }
}

struct StatCard: View {
    let icon: String
    let title: String
    let value: String
    let color: Color
    
    var body: some View {
        VStack(spacing: 8) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(color)
            
            Text(value)
                .font(.title)
                .fontWeight(.bold)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(16)
    }
}

struct ActionRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 30)
            
            Text(title)
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct SettingsRow: View {
    let icon: String
    let title: String
    let color: Color
    
    var body: some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(color)
                .frame(width: 30)
            
            Text(title)
                .font(.body)
                .foregroundColor(.primary)
            
            Spacer()
            
            Image(systemName: "chevron.right")
                .font(.caption)
                .foregroundColor(.secondary)
        }
        .padding()
    }
}

struct EditNameView: View {
    @Binding var name: String
    @Binding var isPresented: Bool
    @Environment(UserStore.self) private var userStore
    @State private var tempName: String = ""
    @State private var showingError = false
    @State private var errorMessage = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Username", text: $tempName)
                        .autocapitalization(.none)
                        .autocorrectionDisabled()
                } footer: {
                    Text("Username must be unique")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("Edit Username")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                tempName = name
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        if tempName.isEmpty {
                            errorMessage = "Username cannot be empty"
                            showingError = true
                            return
                        }
                        
                        // Check if username is unique (in a real app, this would check a server)
                        // For now, we'll just save it
                        if var user = userStore.currentUser {
                            user.name = tempName
                            userStore.currentUser = user
                            name = tempName
                        }
                        isPresented = false
                    }
                    .disabled(tempName.isEmpty)
                }
            }
            .alert("Error", isPresented: $showingError) {
                Button("OK") { }
            } message: {
                Text(errorMessage)
            }
        }
    }
}

struct EditBioView: View {
    @Binding var bio: String
    @Binding var isPresented: Bool
    @Environment(UserStore.self) private var userStore
    @State private var tempBio: String = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    TextField("Bio", text: $tempBio, axis: .vertical)
                        .lineLimit(3...6)
                } footer: {
                    Text("\(tempBio.count)/50 characters")
                        .font(.caption)
                        .foregroundColor(tempBio.count > 50 ? .red : .secondary)
                }
            }
            .navigationTitle("Edit Bio")
            .navigationBarTitleDisplayMode(.inline)
            .onAppear {
                tempBio = bio
            }
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        isPresented = false
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        let finalBio = String(tempBio.prefix(50))
                        if var user = userStore.currentUser {
                            user.bio = finalBio
                            userStore.currentUser = user
                            bio = finalBio
                        }
                        isPresented = false
                    }
                    .disabled(tempBio.count > 50)
                }
            }
        }
    }
}

#Preview {
    ProfileView()
        .environment(VendorStore())
        .environment(UserStore())
}
