//
//  LoginView.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import SwiftUI

struct LoginView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var showError = false

    var body: some View {
        ZStack {
            // Gradient Background
            LinearGradient(
                colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            VStack(spacing: 30) {
                Spacer()

                // Logo Section
                VStack(spacing: 15) {
                    Image(systemName: "iphone")
                        .font(.system(size: 80))
                        .foregroundColor(.white)

                    Text("iPhone App Test")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)

                    Text("Supabase Google Authentication")
                        .font(.subheadline)
                        .foregroundColor(.white.opacity(0.9))
                }
                .padding(.bottom, 50)

                // Login Card
                VStack(spacing: 20) {
                    if let error = authViewModel.errorMessage {
                        ErrorMessageView(message: error)
                    }

                    // Google Sign-In Button
                    Button(action: {
                        Task {
                            await authViewModel.signInWithGoogle()
                        }
                    }) {
                        HStack(spacing: 12) {
                            Image(systemName: "globe")
                                .font(.title2)

                            Text("Mit Google anmelden")
                                .font(.headline)
                        }
                        .foregroundColor(.primary)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.white)
                        .cornerRadius(12)
                        .shadow(color: .black.opacity(0.1), radius: 10, y: 5)
                    }
                    .disabled(authViewModel.isLoading)

                    if authViewModel.isLoading {
                        HStack(spacing: 8) {
                            ProgressView()
                                .scaleEffect(0.8)
                            Text("Anmeldung läuft...")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.8))
                        }
                    }
                }
                .padding(30)
                .background(Color.white.opacity(0.15))
                .cornerRadius(20)
                .padding(.horizontal, 30)

                Spacer()

                // Footer
                Text("Powered by Supabase")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
                    .padding(.bottom, 30)
            }
        }
    }
}

struct ErrorMessageView: View {
    let message: String

    var body: some View {
        HStack(spacing: 10) {
            Image(systemName: "exclamationmark.triangle.fill")
            Text(message)
                .font(.caption)
        }
        .foregroundColor(.white)
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color.red.opacity(0.8))
        .cornerRadius(10)
    }
}

#Preview {
    LoginView()
        .environmentObject(AuthViewModel())
}
