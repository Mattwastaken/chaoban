//
//  PrivacyPolicyView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct PrivacyPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Privacy Policy")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Last updated: 4 January 2026")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("This Privacy Policy explains how Chaoban collects, uses, and protects information when you use the App.")
                        .padding(.top)
                    
                    SectionView(title: "1. Information We Collect", content: "a. Information You Provide\n• Account details (such as username and email address)\n• Reviews, comments, and vendor submissions\n• Photos uploaded to the App\n\nb. Automatically Collected Information\n• Approximate location data for geolocation features\n• Device and usage information related to app interactions")
                    
                    SectionView(title: "2. How We Use Information", content: "Information is used to:\n• Operate and improve Chaoban's features\n• Display nearby vendors using location data\n• Review and manage user-submitted content\n• Maintain platform safety, quality, and integrity")
                    
                    SectionView(title: "3. Location Data", content: "Location data is used solely to support vendor discovery features. You may disable location access at any time through your device settings.")
                    
                    SectionView(title: "4. Content Review", content: "All user submissions may be reviewed by staff before publication to ensure accuracy, relevance, and compliance with platform standards.")
                    
                    SectionView(title: "5. Data Sharing", content: "Chaoban does not sell or rent personal data. Information may be disclosed only:\n• To comply with legal obligations\n• To protect the rights, safety, or property of users, vendors, or Chaoban")
                    
                    SectionView(title: "6. Data Storage and Security", content: "Reasonable administrative and technical measures are taken to protect user information. However, no method of transmission or storage is completely secure.")
                    
                    SectionView(title: "7. User Rights", content: "You may request to:\n• Access or correct your personal data\n• Delete your account and associated data\n\nRequests may be made using the contact information below.")
                    
                    SectionView(title: "8. Children's Privacy", content: "Chaoban is not intended for children under the age of 13. We do not knowingly collect personal information from children.")
                    
                    SectionView(title: "9. Changes to This Policy", content: "This Privacy Policy may be updated periodically. Continued use of the App indicates acceptance of any changes.")
                    
                    SectionView(title: "10. Contact", content: "For privacy-related questions or requests, please contact: techcouncil@students.isb.ac.th")
                }
                .padding()
            }
            .navigationTitle("Privacy Policy")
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
    PrivacyPolicyView()
}

