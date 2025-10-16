import SwiftUI
import Supabase
import AuthenticationServices

struct ContentView: View {
    @State private var isLoading = false
    @State private var userName: String?
    @State private var errorMessage: String?
    @StateObject private var contextProvider = PresentationContextProvider()

    // Supabase Client
    let supabase = SupabaseClient(
        supabaseURL: URL(string: "https://hsbjflixgavjqxvnkivi.supabase.co")!,
        supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImhzYmpmbGl4Z2F2anF4dm5raXZpIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NTk0MTAzOTYsImV4cCI6MjA3NDk4NjM5Nn0.voTOMgBYk_ePD4QhYJoFNmNgyewOoWDJeK1avau5UKE"
    )

    var body: some View {
        VStack(spacing: 30) {
            Text("Google Login Test")
                .font(.largeTitle)
                .fontWeight(.bold)

            if let userName = userName {
                VStack(spacing: 15) {
                    Image(systemName: "checkmark.circle.fill")
                        .font(.system(size: 60))
                        .foregroundColor(.green)

                    Text("Eingeloggt!")
                        .font(.title2)
                        .fontWeight(.semibold)

                    Text(userName)
                        .font(.body)
                        .foregroundColor(.secondary)

                    Button("Abmelden") {
                        Task {
                            await signOut()
                        }
                    }
                    .buttonStyle(.borderedProminent)
                    .tint(.red)
                }
            } else {
                if isLoading {
                    ProgressView()
                        .scaleEffect(1.5)
                } else {
                    VStack(spacing: 20) {
                        if let error = errorMessage {
                            Text(error)
                                .foregroundColor(.red)
                                .multilineTextAlignment(.center)
                                .padding()
                                .background(Color.red.opacity(0.1))
                                .cornerRadius(10)
                        }

                        Button {
                            Task {
                                await signInWithGoogle()
                            }
                        } label: {
                            HStack {
                                Image(systemName: "person.circle.fill")
                                Text("Mit Google anmelden")
                            }
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(10)
                        }
                        .padding(.horizontal)
                    }
                }
            }
        }
        .padding()
        .onOpenURL { url in
            Task {
                await handleDeepLink(url)
            }
        }
        .task {
            await checkSession()
        }
    }

    func checkSession() async {
        do {
            let session = try await supabase.auth.session
            let user = session.user
            userName = user.userMetadata["full_name"]?.stringValue ?? user.email ?? "Unbekannt"
        } catch {
            print("Keine aktive Session")
        }
    }

    func signInWithGoogle() async {
        isLoading = true
        errorMessage = nil

        do {
            print("[OAuth] Starting Google Sign In...")

            // Use Universal Link (already configured in Supabase!)
            // The webpage will redirect back to our app via googleauthtest://
            // WICHTIG: Direkt zur HTML-Datei redirecten, nicht zu /auth/callback!
            // Vercel würde /auth/callback zur React-App umleiten!
            let url = try supabase.auth.getOAuthSignInURL(
                provider: .google,
                redirectTo: URL(string: "https://beta.habdawas.at/auth-callback-native.html?platform=ios&app=googletest")!
            )

            print("[OAuth] Opening ASWebAuthenticationSession with URL: \(url)")

            // Use ASWebAuthenticationSession - the correct iOS API for OAuth!
            await MainActor.run {
                let session = ASWebAuthenticationSession(
                    url: url,
                    callbackURLScheme: "googleauthtest"
                ) { callbackURL, error in
                    if let error = error {
                        print("[OAuth] ASWebAuthenticationSession error: \(error)")
                        self.errorMessage = "Login abgebrochen"
                        self.isLoading = false
                        return
                    }

                    if let callbackURL = callbackURL {
                        print("[OAuth] Callback received: \(callbackURL)")
                        Task {
                            await self.handleDeepLink(callbackURL)
                        }
                    }
                }

                session.presentationContextProvider = self.contextProvider
                session.prefersEphemeralWebBrowserSession = false

                print("[OAuth] Starting authentication session...")
                session.start()
            }

        } catch {
            print("[OAuth] Error: \(error)")
            errorMessage = "Fehler: \(error.localizedDescription)"
            isLoading = false
        }
    }

    func handleDeepLink(_ url: URL) async {
        print("[Deep Link] Received: \(url.absoluteString)")

        do {
            // Handle OAuth callback
            let session = try await supabase.auth.session(from: url)

            print("[OAuth] Session established!")

            let user = session.user
            userName = user.userMetadata["full_name"]?.stringValue ?? user.email ?? "Unbekannt"

            isLoading = false

        } catch {
            print("[OAuth] Callback error: \(error)")
            errorMessage = "Login fehlgeschlagen: \(error.localizedDescription)"
            isLoading = false
        }
    }

    func signOut() async {
        do {
            try await supabase.auth.signOut()
            userName = nil
            errorMessage = nil
        } catch {
            errorMessage = "Abmeldung fehlgeschlagen"
        }
    }
}

// ASWebAuthenticationSession benötigt einen PresentationContextProvider
class PresentationContextProvider: NSObject, ObservableObject, ASWebAuthenticationPresentationContextProviding {
    func presentationAnchor(for session: ASWebAuthenticationSession) -> ASPresentationAnchor {
        // Get the key window
        let scenes = UIApplication.shared.connectedScenes
        let windowScene = scenes.first as? UIWindowScene
        let window = windowScene?.windows.first
        return window ?? ASPresentationAnchor()
    }
}
