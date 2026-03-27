//
//  TermsOfServiceView.swift
//  Chaoban
//
//  Created by Smith (Matt) Thamakaison on 1/1/26.
//

import SwiftUI

struct TermsOfServiceView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Terms of Service")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                    
                    Text("Last updated: 4 January 2026")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    
                    Text("By accessing or using Chaoban (\"the App\"), you agree to be bound by these Terms of Service (\"Terms\"). If you do not agree to these Terms, you may not use the App.")
                        .padding(.top)
                    
                    SectionView(title: "1. Purpose of the App", content: "Chaoban is an application designed to highlight local Thai food stalls and small vendors that are often overlooked by mainstream platforms. The App enables users to discover vendors through geolocation, view vendor profiles, read and submit reviews, and contribute information about new vendors.")
                    
                    SectionView(title: "2. Eligibility", content: "You must be at least 13 years old to use the App. By using Chaoban, you represent and warrant that you meet this requirement.")
                    
                    SectionView(title: "3. User Accounts", content: "You are responsible for maintaining the confidentiality of your account and for all activities conducted under your account. You agree to provide accurate, complete, and up-to-date information when creating and using the App.")
                    
                    SectionView(title: "4. User-Generated Content", content: "Users may submit text, images, reviews, and vendor information (\"User Content\").\n\nBy submitting User Content, you:\n• Confirm that you own or have the necessary rights to submit the content\n• Grant Chaoban a non-exclusive, royalty-free, worldwide licence to use, display, reproduce, and distribute the content within the App\n• Acknowledge that all submissions may be reviewed, edited, delayed, or rejected before publication\n\nChaoban reserves the right to remove any content that is inaccurate, misleading, offensive, or in violation of these Terms.")
                    
                    SectionView(title: "5. Vendor Information", content: "Vendor profiles are based on user submissions and reviewed by staff before publication. Chaoban does not guarantee the accuracy, availability, pricing, or quality of any vendor, product, or service listed.")
                    
                    SectionView(title: "6. Prohibited Use", content: "You agree not to:\n• Submit false, misleading, or deceptive information\n• Harass, impersonate, or harm other users or vendors\n• Upload content that infringes on intellectual property or privacy rights\n• Attempt to interfere with or misuse the App's systems or features")
                    
                    SectionView(title: "7. Intellectual Property", content: "All content, branding, design, and functionality of Chaoban, excluding User Content, are the property of Chaoban and may not be copied, reproduced, or used without permission.")
                    
                    SectionView(title: "8. Disclaimer", content: "Chaoban is provided on an \"as is\" and \"as available\" basis. Chaoban does not endorse or guarantee any vendor listed on the App.")
                    
                    SectionView(title: "9. Limitation of Liability", content: "To the maximum extent permitted by law, Chaoban shall not be liable for any direct, indirect, incidental, or consequential damages arising from the use of the App.")
                    
                    SectionView(title: "10. Changes to Terms", content: "These Terms may be updated from time to time. Continued use of Chaoban after changes are made constitutes acceptance of the updated Terms.")
                    
                    SectionView(title: "11. Contact", content: "For questions regarding these Terms, please contact: techcouncil@students.isb.ac.th")
                }
                .padding()
            }
            .navigationTitle("Terms of Service")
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

struct SectionView: View {
    let title: String
    let content: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.headline)
            Text(content)
                .font(.body)
        }
    }
}

#Preview {
    TermsOfServiceView()
}

