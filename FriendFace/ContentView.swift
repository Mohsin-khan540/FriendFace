//
//  ContentView.swift
//  FriendFace
//
//  Created by Mohsin khan on 01/10/2025.
//


import SwiftUI

struct ContentView: View {
    @Environment(\.modelContext) var modelcontext
    @State var viewModel = UserViewModel()
    var body: some View {
        NavigationStack {
            List(viewModel.users) { user in
                NavigationLink(destination: UserDetailView(user : user)) {
                    HStack {
                        Text(user.name)
                        Spacer()
                        Circle()
                            .fill(user.isActive ? .green : .red)
                            .frame(width: 15, height: 15)
                    }
                }
                .listRowSeparator(.visible)
                   .buttonStyle(.plain)
            }

            .navigationTitle("Users")
            .task {
                if viewModel.users.isEmpty {
                  await viewModel.fetchUsers(context: modelcontext)
                }
            }
        }
    }
}

#Preview {
    ContentView()
        .modelContainer(for : User.self)
}
