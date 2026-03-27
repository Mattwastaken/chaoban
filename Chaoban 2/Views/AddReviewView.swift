//
//  AddReviewView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct AddReviewView: View {
    let vendor: Vendor
    @Environment(VendorStore.self) private var vendorStore
    @Environment(\.dismiss) private var dismiss
    
    @State private var rating: Int = 5
    @State private var comment: String = ""
    @State private var userName: String = "You"
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 24) {
                    // Rating Section
                    VStack(alignment: .leading, spacing: 16) {
                        Text("Rating")
                            .font(.headline)
                            .foregroundColor(.primary)
                        
                        HStack(spacing: 16) {
                            ForEach(1...5, id: \.self) { star in
                                Button(action: {
                                    withAnimation(.spring(response: 0.2)) {
                                        rating = star
                                    }
                                }) {
                                    Image(systemName: star <= rating ? "star.fill" : "star")
                                        .font(.system(size: 40))
                                        .foregroundColor(star <= rating ? .yellow : .gray.opacity(0.3))
                                        .scaleEffect(star <= rating ? 1.1 : 1.0)
                                }
                                .buttonStyle(.plain)
                            }
                        }
                        
                        Text(rating == 1 ? "Poor" : rating == 2 ? "Fair" : rating == 3 ? "Good" : rating == 4 ? "Very Good" : "Excellent")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .padding(.top, 4)
                    }
                    .padding()
                    .background(Color(.systemGray6))
                    .cornerRadius(12)
                    
                    // Review Section
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Your Review")
                            .font(.headline)
                        
                        TextField("Your name", text: $userName)
                            .textFieldStyle(.roundedBorder)
                        
                        ZStack(alignment: .topLeading) {
                            if comment.isEmpty {
                                Text("Share your experience...")
                                    .foregroundColor(.secondary.opacity(0.6))
                                    .padding(.horizontal, 8)
                                    .padding(.vertical, 12)
                            }
                            
                            TextEditor(text: $comment)
                                .frame(minHeight: 150)
                                .scrollContentBackground(.hidden)
                                .background(Color.clear)
                        }
                        .padding(4)
                        .background(Color(.systemGray6))
                        .cornerRadius(8)
                    }
                    .padding()
                }
                .padding()
            }
            .navigationTitle("Write a Review")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") {
                        dismiss()
                    }
                }
                
                ToolbarItem(placement: .confirmationAction) {
                    Button("Submit") {
                        submitReview()
                    }
                    .fontWeight(.semibold)
                    .disabled(comment.isEmpty)
                }
            }
        }
    }
    
    private func submitReview() {
        let review = Review(
            vendorId: vendor.id,
            userId: UUID().uuidString,
            userName: userName,
            rating: rating,
            comment: comment
        )
        
        vendorStore.addReview(review)
        dismiss()
    }
}

#Preview {
    AddReviewView(vendor: VendorStore().vendors[0])
        .environment(VendorStore())
}
