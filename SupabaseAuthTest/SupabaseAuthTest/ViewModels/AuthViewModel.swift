//
//  AuthViewModel.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import Foundation
import Supabase
import AuthenticationServices

@MainActor
class AuthViewModel: ObservableObject {
    @Published var currentUser: User?
    @Published var isLoading = false
    @Published var errorMessage: String?

    private let supabase = SupabaseClientManager.shared.client

    init() {
        setupAuthStateListener()
    }

    // MARK: - Auth State

    func checkAuthState() {
        Task {
            isLoading = true
            defer { isLoading = false }

            do {
                let session = try await supabase.auth.session
                currentUser = session.user
                print("✅ User is signed in: \(session.user.email ?? "No email")")
            } catch {
                currentUser = nil
                print("ℹ️ No active session")
            }
        }
    }

    private func setupAuthStateListener() {
        Task {
            for await state in await supabase.auth.authStateChanges {
                print("🔄 Auth state changed: \(state.event)")

                switch state.event {
                case .signedIn:
                    currentUser = state.session?.user
                    errorMessage = nil
                    print("✅ User signed in: \(state.session?.user.email ?? "No email")")

                case .signedOut:
                    currentUser = nil
                    print("ℹ️ User signed out")

                case .tokenRefreshed:
                    currentUser = state.session?.user
                    print("🔄 Token refreshed")

                default:
                    break
                }
            }
        }
    }

    // MARK: - Sign In with Google

    func signInWithGoogle() async {
        isLoading = true
        errorMessage = nil

        do {
            // Open Google OAuth in Safari
            let url = try await supabase.auth.getOAuthSignInURL(
                provider: .google,
                redirectTo: URL(string: "supabaseauthtest://oauth-callback")
            )

            print("📍 Opening Google OAuth URL: \(url)")

            // Open URL in Safari for OAuth
            await UIApplication.shared.open(url)

        } catch {
            errorMessage = "Google Anmeldung fehlgeschlagen: \(error.localizedDescription)"
            print("❌ Google Sign-In Error: \(error)")
            isLoading = false
        }
    }

    // MARK: - Handle OAuth Callback

    func handleOAuthCallback(url: URL) async {
        do {
            try await supabase.auth.session(from: url)
            print("✅ OAuth callback handled successfully")
            isLoading = false
        } catch {
            errorMessage = "OAuth Callback Fehler: \(error.localizedDescription)"
            print("❌ OAuth Callback Error: \(error)")
            isLoading = false
        }
    }

    // MARK: - Sign Out

    func signOut() async {
        isLoading = true
        errorMessage = nil

        do {
            try await supabase.auth.signOut()
            currentUser = nil
            print("✅ User signed out successfully")
        } catch {
            errorMessage = "Abmeldung fehlgeschlagen: \(error.localizedDescription)"
            print("❌ Sign Out Error: \(error)")
        }

        isLoading = false
    }
}
