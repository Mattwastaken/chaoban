//
//  HelpChatView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct HelpChatView: View {
    let title: String
    let initialMessage: String
    @State private var messages: [ChatMessage] = []
    @State private var userInput = ""
    @State private var showingResponse = false
    
    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 16) {
                    // Initial bot message
                    HStack {
                        VStack(alignment: .leading, spacing: 8) {
                            Text("Chaoban Support")
                                .font(.headline)
                            Text(initialMessage)
                                .font(.body)
                                .padding()
                                .background(Color(.systemGray6))
                                .cornerRadius(16)
                        }
                        Spacer()
                    }
                    
                    // User messages
                    ForEach(messages) { message in
                        if message.isUser {
                            HStack {
                                Spacer()
                                Text(message.text)
                                    .font(.body)
                                    .padding()
                                    .background(Color.black)
                                    .foregroundColor(.white)
                                    .cornerRadius(16)
                            }
                        } else {
                            HStack {
                                VStack(alignment: .leading, spacing: 8) {
                                    Text("Chaoban Support")
                                        .font(.headline)
                                    Text(message.text)
                                        .font(.body)
                                        .padding()
                                        .background(Color(.systemGray6))
                                        .cornerRadius(16)
                                }
                                Spacer()
                            }
                        }
                    }
                }
                .padding()
            }
            
            // Input area
            HStack(spacing: 12) {
                TextField("Type your message...", text: $userInput, axis: .vertical)
                    .textFieldStyle(.roundedBorder)
                    .lineLimit(1...4)
                
                Button(action: sendMessage) {
                    Image(systemName: "arrow.up.circle.fill")
                        .font(.title2)
                        .foregroundColor(userInput.isEmpty ? .gray : .black)
                }
                .disabled(userInput.isEmpty)
            }
            .padding()
            .background(Color(.systemBackground))
        }
        .navigationTitle(title)
        .navigationBarTitleDisplayMode(.inline)
    }
    
    private func sendMessage() {
        guard !userInput.isEmpty else { return }
        let userMessage = ChatMessage(text: userInput, isUser: true)
        messages.append(userMessage)
        userInput = ""
        
        // Simulate bot response
        DispatchQueue.main.asyncAfter(deadline: .now() + 1) {
            let botResponse = ChatMessage(
                text: "Thank you for your message. Our team will review your request and get back to you soon. Is there anything else we can help you with?",
                isUser: false
            )
            messages.append(botResponse)
        }
    }
}

struct ChatMessage: Identifiable {
    let id = UUID()
    let text: String
    let isUser: Bool
}

#Preview {
    NavigationStack {
        HelpChatView(title: "Help Center", initialMessage: "Hi, how can we help?")
    }
}

