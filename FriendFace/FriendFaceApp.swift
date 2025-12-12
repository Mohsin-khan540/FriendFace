//
//  FriendFaceApp.swift
//  FriendFace
//
//  Created by Mohsin khan on 01/10/2025.
//

import SwiftUI
import SwiftData

@main
struct FriendFaceApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for : User.self)
    }
}
