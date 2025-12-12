//
//  UserDetailView.swift
//  FriendFace
//
//  Created by Mohsin khan on 02/10/2025

import SwiftUI

struct UserDetailView: View {
    let user : User
    
    var body: some View {
        ScrollView {
            VStack(alignment: .leading , spacing: 24) {
                HStack {
                    Circle()
                        .fill(user.isActive ? .green : .red)
                        .frame(width: 14, height: 14)
                    Text(user.isActive ? "Active" : "Inactive")
                        .foregroundColor(user.isActive ? .green : .red)
                        .font(.headline)
                }
                
                Divider()
                VStack(alignment: .leading, spacing: 8) {
                    Text("Registered: \(user.registered)")
                    Text("Age: \(user.age)")
                    Text("Company: \(user.company)")
                    Text("Email: \(user.email)")
                    Text("Address: \(user.address)")
                }
                .font(.subheadline)
                .foregroundColor(.secondary)
                
                Divider()
                
                VStack(alignment: .leading, spacing: 6) {
                    Text("About")
                        .font(.headline)
                    Text(user.about)
                        .font(.body)
                        .foregroundColor(.primary)
                        .multilineTextAlignment(.leading)
                }
                
                Divider()
                
                if !user.tags.isEmpty {
                    VStack(alignment: .leading, spacing: 10) {
                        Text("Tags")
                            .font(.headline)
                        VStack {
                            ForEach(user.tags, id: \.self) { tag in
                                Text(tag)
                                    .font(.caption)
                                    .padding(.vertical, 6)
                                    .padding(.horizontal, 12)
                                    .background(Color.blue.opacity(0.15))
                                    .clipShape(Capsule())
                            }
                        }
                    }
                }
                
                Divider()
                
                if !user.friends.isEmpty {
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Friends")
                            .font(.headline)
                        ForEach(user.friends) { friend in
                            HStack {
                                Image(systemName: "person.circle.fill")
                                    .foregroundColor(.blue)
                                Text(friend.name)
                                    .font(.body)
                            }
                        }
                    }
                }
            }
            .padding()
        }
        .navigationTitle(user.name)
        .navigationBarTitleDisplayMode(.inline)
    }
}

#Preview {
    UserDetailView(user: User(
        id: "1",
        isActive: true,
        name: "Mohsin Khan",
        age: 25,
        company: "OpenAI",
        email: "mohsin.khan@example.com",
        address: "123 Main Street, Karachi, Pakistan",
        about: "iOS Developer learning SwiftUI and SwiftData. Passionate about creating clean apps with Swift.",
        registered: Date(),
        tags: ["Swift", "iOS", "Developer"],
        friends: [
            Friend(id: "f1", name: "Ali"),
            Friend(id: "f2", name: "Sara")
        ]
    ))
}
