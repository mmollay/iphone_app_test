//
//  SupabaseAuthTestApp+URLHandler.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import SwiftUI

extension SupabaseAuthTestApp {
    func handleURL(_ url: URL) {
        // Handle OAuth callback
        Task {
            await authViewModel.handleOAuthCallback(url: url)
        }
    }
}

// Add to your App struct's body:
// .onOpenURL { url in
//     handleURL(url)
// }
