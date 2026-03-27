//
//  SubmitVendorView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI
import PhotosUI

struct SubmitVendorView: View {
    @Environment(VendorStore.self) private var vendorStore
    @Environment(LocationManager.self) private var locationManager
    @Environment(UserStore.self) private var userStore
    @State private var name = ""
    @State private var description = ""
    @State private var cuisineType = ""
    @State private var address = ""
    @State private var contactInfo = ""
    @State private var selectedPhotos: [PhotosPickerItem] = []
    @State private var photoData: [Data] = []
    @State private var showingSuccessAlert = false
    @State private var latitude: Double = 13.7563
    @State private var longitude: Double = 100.5018
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Vendor Information") {
                    TextField("Vendor Name", text: $name)
                    TextField("Cuisine Type", text: $cuisineType)
                    TextEditor(text: $description)
                        .frame(minHeight: 100)
                }
                
                Section("Location") {
                    TextField("Address", text: $address)
                    
                    Button("Use Current Location") {
                        if let location = locationManager.location {
                            latitude = location.coordinate.latitude
                            longitude = location.coordinate.longitude
                        } else {
                            locationManager.requestLocationPermission()
                            locationManager.startLocationUpdates()
                        }
                    }
                    
                    HStack {
                        Text("Latitude:")
                        TextField("Latitude", value: $latitude, format: .number)
                            .keyboardType(.decimalPad)
                    }
                    
                    HStack {
                        Text("Longitude:")
                        TextField("Longitude", value: $longitude, format: .number)
                            .keyboardType(.decimalPad)
                    }
                }
                
                Section("Photos") {
                    PhotosPicker(
                        selection: $selectedPhotos,
                        maxSelectionCount: 5,
                        matching: .images
                    ) {
                        Label("Select Photos", systemImage: "photo.on.rectangle")
                    }
                    .onChange(of: selectedPhotos) { _, newItems in
                        Task {
                            photoData = []
                            for item in newItems {
                                if let data = try? await item.loadTransferable(type: Data.self) {
                                    photoData.append(data)
                                }
                            }
                        }
                    }
                    
                    if !photoData.isEmpty {
                        ScrollView(.horizontal, showsIndicators: false) {
                            HStack(spacing: 12) {
                                ForEach(photoData.indices, id: \.self) { index in
                                    if let uiImage = UIImage(data: photoData[index]) {
                                        Image(uiImage: uiImage)
                                            .resizable()
                                            .scaledToFill()
                                            .frame(width: 100, height: 100)
                                            .cornerRadius(8)
                                    }
                                }
                            }
                        }
                    }
                }
                
                Section("Contact (Optional)") {
                    TextField("Phone or Email", text: $contactInfo)
                }
                
                Section {
                    Button(action: submitVendor) {
                        HStack {
                            Spacer()
                            Text("Submit for Review")
                                .fontWeight(.semibold)
                            Spacer()
                        }
                    }
                    .disabled(!isFormValid)
                }
            }
            .navigationTitle("Submit Vendor")
            .alert("Submission Successful", isPresented: $showingSuccessAlert) {
                Button("OK") {
                    resetForm()
                }
            } message: {
                Text("Your vendor submission has been received and will be reviewed by our team. Thank you!")
            }
        }
    }
    
    private var isFormValid: Bool {
        !name.isEmpty &&
        !description.isEmpty &&
        !cuisineType.isEmpty &&
        !address.isEmpty
    }
    
    private func submitVendor() {
        let location = Vendor.Location(
            latitude: latitude,
            longitude: longitude,
            address: address
        )
        
        let submission = VendorSubmission(
            name: name,
            description: description,
            location: location,
            cuisineType: cuisineType,
            photos: photoData,
            contactInfo: contactInfo.isEmpty ? nil : contactInfo,
            submittedBy: "User" // In a real app, this would be the logged-in user
        )
        
        vendorStore.addSubmission(submission)
        showingSuccessAlert = true
    }
    
    private func resetForm() {
        name = ""
        description = ""
        cuisineType = ""
        address = ""
        contactInfo = ""
        selectedPhotos = []
        photoData = []
        latitude = 13.7563
        longitude = 100.5018
    }
}

#Preview {
    SubmitVendorView()
        .environment(VendorStore())
        .environment(LocationManager())
}

