//
//  ProfileView.swift
//  SupabaseAuthTest
//
//  Created on 2025-10-15.
//

import SwiftUI

struct ProfileView: View {
    @EnvironmentObject var authViewModel: AuthViewModel
    @State private var showLogoutConfirmation = false

    var body: some View {
        ZStack {
            // Gradient Background
            LinearGradient(
                colors: [Color(hex: "667eea"), Color(hex: "764ba2")],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(spacing: 30) {
                    // Header
                    VStack(spacing: 10) {
                        Text("📱 iPhone App Test")
                            .font(.title2)
                            .fontWeight(.bold)
                            .foregroundColor(.white)

                        Text("Erfolgreich angemeldet!")
                            .font(.subheadline)
                            .foregroundColor(.white.opacity(0.9))
                    }
                    .padding(.top, 50)

                    // Profile Card
                    VStack(spacing: 25) {
                        // Avatar
                        if let avatarURL = authViewModel.currentUser?.userMetadata?["avatar_url"] as? String,
                           let url = URL(string: avatarURL) {
                            AsyncImage(url: url) { image in
                                image
                                    .resizable()
                                    .aspectRatio(contentMode: .fill)
                            } placeholder: {
                                ProgressView()
                            }
                            .frame(width: 100, height: 100)
                            .clipShape(Circle())
                            .overlay(
                                Circle()
                                    .stroke(Color(hex: "667eea"), lineWidth: 4)
                            )
                        } else {
                            Image(systemName: "person.circle.fill")
                                .resizable()
                                .frame(width: 100, height: 100)
                                .foregroundColor(Color(hex: "667eea"))
                        }

                        // User Info
                        VStack(spacing: 8) {
                            Text(authViewModel.currentUser?.userMetadata?["full_name"] as? String ?? "Kein Name")
                                .font(.title)
                                .fontWeight(.bold)
                                .foregroundColor(.primary)

                            Text(authViewModel.currentUser?.email ?? "Keine E-Mail")
                                .font(.subheadline)
                                .foregroundColor(.secondary)
                        }

                        Divider()
                            .padding(.vertical, 10)

                        // User Details
                        VStack(alignment: .leading, spacing: 15) {
                            DetailRow(label: "User ID", value: authViewModel.currentUser?.id.uuidString ?? "N/A")

                            DetailRow(
                                label: "Provider",
                                value: authViewModel.currentUser?.appMetadata["provider"] as? String ?? "Unknown"
                            )

                            DetailRow(
                                label: "Angemeldet seit",
                                value: formatDate(authViewModel.currentUser?.createdAt)
                            )
                        }
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)

                        // Logout Button
                        Button(action: {
                            showLogoutConfirmation = true
                        }) {
                            HStack {
                                Image(systemName: "arrow.right.square")
                                Text("Abmelden")
                                    .fontWeight(.semibold)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(12)
                        }
                        .padding(.top, 10)
                    }
                    .padding(30)
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.1), radius: 20, y: 10)
                    .padding(.horizontal, 30)
                }
                .padding(.bottom, 30)
            }
        }
        .alert("Abmelden", isPresented: $showLogoutConfirmation) {
            Button("Abbrechen", role: .cancel) { }
            Button("Abmelden", role: .destructive) {
                Task {
                    await authViewModel.signOut()
                }
            }
        } message: {
            Text("Möchtest du dich wirklich abmelden?")
        }
    }

    private func formatDate(_ date: Date?) -> String {
        guard let date = date else { return "N/A" }
        let formatter = DateFormatter()
        formatter.dateStyle = .long
        formatter.timeStyle = .short
        formatter.locale = Locale(identifier: "de_DE")
        return formatter.string(from: date)
    }
}

struct DetailRow: View {
    let label: String
    let value: String

    var body: some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(label.uppercased())
                .font(.caption)
                .fontWeight(.semibold)
                .foregroundColor(Color(hex: "667eea"))

            Text(value)
                .font(.body)
                .foregroundColor(.primary)
        }
    }
}

#Preview {
    ProfileView()
        .environmentObject(AuthViewModel())
}
