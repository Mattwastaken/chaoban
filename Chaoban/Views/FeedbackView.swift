//
//  FeedbackView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct FeedbackView: View {
    @State private var feedback = ""
    @State private var showingHelpCenter = false
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                Text("Share your feedback")
                    .font(.title2)
                    .fontWeight(.bold)
                
                Text("Thank you for sending us your ideas, issues or appreciations. We can't respond individually, but we'll pass it on to the teams who are working to make Chaoban better for everyone. If you do have a specific question or need resolving a problem, you can visit our **Help Center** or **contact us** to connect with our support team.")
                    .font(.body)
                    .foregroundColor(.secondary)
                    .onTapGesture { location in
                        // Handle tap
                    }
                    .overlay(
                        HStack {
                            Button(action: { showingHelpCenter = true }) {
                                Text("Help Center")
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .foregroundColor(.clear)
                            }
                            .frame(width: 100)
                            
                            Spacer()
                            
                            Button(action: { showingHelpCenter = true }) {
                                Text("contact us")
                                    .font(.body)
                                    .fontWeight(.bold)
                                    .foregroundColor(.clear)
                            }
                            .frame(width: 100)
                        }
                    )
                
                TextField("Write your feedback here", text: $feedback, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(5...10)
                
                Button(action: {
                    // Submit feedback
                }) {
                    Text("Submit")
                        .font(.headline)
                        .foregroundColor(feedback.isEmpty ? .gray : .white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(feedback.isEmpty ? Color(.systemGray5) : Color.black)
                        .cornerRadius(12)
                }
                .disabled(feedback.isEmpty)
            }
            .padding()
        }
        .navigationTitle("Feedback")
        .navigationBarTitleDisplayMode(.inline)
        .sheet(isPresented: $showingHelpCenter) {
            HelpCenterView()
        }
    }
}

#Preview {
    NavigationStack {
        FeedbackView()
    }
}

