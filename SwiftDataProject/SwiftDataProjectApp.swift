//
//  SwiftDataProjectApp.swift
//  SwiftDataProject
//
//  Created by Gabriel on 10/04/2026.
//

import SwiftUI
import SwiftData

@main
struct SwiftDataProjectApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }.modelContainer(for: [User.self, Post.self])
    }
}
