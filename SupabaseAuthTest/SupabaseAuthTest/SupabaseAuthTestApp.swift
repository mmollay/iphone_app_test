//
//  SupabaseAuthTestApp.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import SwiftUI

@main
struct SupabaseAuthTestApp: App {
    @StateObject private var authViewModel = AuthViewModel()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(authViewModel)
                .onOpenURL { url in
                    // Handle OAuth callback
                    Task {
                        await authViewModel.handleOAuthCallback(url: url)
                    }
                }
        }
    }
}
