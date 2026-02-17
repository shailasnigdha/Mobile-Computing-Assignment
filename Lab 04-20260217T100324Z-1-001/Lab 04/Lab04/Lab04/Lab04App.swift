//
//  Lab04App.swift
//  Lab04
//
//  Created by macos on 4/2/26.
//

import SwiftUI
import Firebase

@main
struct Lab04App: App {

    @StateObject private var authVM = AuthViewModel()

    init() {
        FirebaseApp.configure()
        print("Firebase configured!")
    }

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(authVM)
        }
    }
}
