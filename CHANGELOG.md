# Changelog

Alle wichtigen Änderungen an diesem Projekt werden in dieser Datei dokumentiert.

Das Format basiert auf [Keep a Changelog](https://keepachangelog.com/de/1.0.0/),
und dieses Projekt folgt [Semantic Versioning](https://semver.org/lang/de/).

## [0.1.0] - 2025-10-15

### Hinzugefügt

#### 🚀 Initial Release - Native iOS App
- ✅ **SwiftUI App** für iOS 17+
- ✅ **Google OAuth 2.0** Authentication via Supabase
- ✅ **Supabase Swift SDK** Integration (v2.5.0)
- ✅ **Native iOS** Implementierung mit Swift Package Manager

#### 📱 UI/UX Features
- ✅ **LoginView** - Gradient Design mit Google Login Button
- ✅ **ProfileView** - Benutzerprofile mit Avatar und Metadaten
- ✅ **LoadingView** - Ladebildschirm während Initialisierung
- ✅ **Responsive Design** - Portrait & Landscape Support
- ✅ **Error Handling** - Benutzerfreundliche Fehlermeldungen mit Alerts
- ✅ **Logout Confirmation** - Dialog vor Abmeldung

#### 🔐 Authentication
- ✅ **OAuth Flow** - Google Sign-In mit Safari
- ✅ **Deep Linking** - OAuth Callback Handling (`supabaseauthtest://`)
- ✅ **Session Management** - Automatische Token-Aktualisierung
- ✅ **Auth State Listener** - Echtzeit Auth-Status Updates
- ✅ **Auto-Login** - Session-Persistierung über App-Neustarts
- ✅ **Secure Storage** - Credentials in Info.plist

#### 🏗 Architektur
- ✅ **MVVM Pattern** - AuthViewModel für State Management
- ✅ **SwiftUI** - Deklarative UI mit @StateObject/@EnvironmentObject
- ✅ **Async/Await** - Moderne Swift Concurrency
- ✅ **Service Layer** - SupabaseClientManager Singleton
- ✅ **Configuration** - Config.swift für Environment-Variablen
- ✅ **Extensions** - ColorExtension für Hex-Farben

#### 📂 Projekt-Struktur
```
SupabaseAuthTest/
├── Views/              LoginView, ProfileView
├── ViewModels/         AuthViewModel
├── Services/           SupabaseClient
├── Models/             Config
└── Resources/          ColorExtension
```

#### 🎨 Design System
- **Color Scheme** - Gradient (Purple #667eea → #764ba2)
- **Typography** - SF Pro (System Font)
- **Components** - Custom ErrorMessageView, DetailRow
- **Icons** - SF Symbols (System Icons)
- **Spacing** - Konsistente Padding-Werte

#### 🔧 Konfiguration
- ✅ **Info.plist** - Supabase Credentials & URL Scheme
- ✅ **Package.swift** - SPM Dependencies Definition
- ✅ **URL Scheme** - `supabaseauthtest://oauth-callback`
- ✅ **Bundle ID** - Konfigurierbar für verschiedene Environments

#### 📚 Dokumentation
- ✅ **README.md** - Vollständige Setup & Usage Dokumentation
- ✅ **Inline Comments** - Code-Dokumentation
- ✅ **TODO Comments** - Zukünftige Verbesserungen
- ✅ **CHANGELOG.md** - Version History

#### 🛠 Development Tools
- ✅ **.gitignore** - Xcode, SPM, macOS Excludes
- ✅ **VERSION** - Semantic Versioning (0.1.0)
- ✅ **Swift Package Manager** - Dependency Management

### Technologie

#### Frontend
- **SwiftUI** - iOS 17.0+
- **Swift** - 5.9+
- **Xcode** - 15.0+

#### Backend & Auth
- **Supabase** - BaaS (Backend as a Service)
- **Supabase Swift SDK** - 2.5.0+
- **Google OAuth** - OAuth 2.0 Provider

#### Dependencies
- `supabase-swift` (2.5.0+) - Supabase Client Library

### Features im Detail

#### Google Sign-In Flow
1. Benutzer klickt "Mit Google anmelden"
2. Safari öffnet sich mit Google OAuth URL
3. Benutzer autorisiert App
4. Redirect zu `supabaseauthtest://oauth-callback`
5. App verarbeitet Callback
6. Session wird erstellt
7. User wird zum Profil weitergeleitet

#### Auto-Login
- Session wird in Supabase Client gespeichert
- Bei App-Start: `checkAuthState()` prüft aktive Session
- Falls vorhanden: Direkter Login ohne User-Interaktion

#### Profile Display
- **Avatar** - AsyncImage von Google
- **Name** - Aus `user_metadata.full_name`
- **Email** - User Email
- **User ID** - UUID
- **Provider** - "google"
- **Angemeldet seit** - Formatiertes Datum (DE)

### Sicherheit

- ✅ **Anon Key** - Sicher für Client-Side (Public)
- ✅ **OAuth** - Industry-Standard Authentication
- ✅ **HTTPS** - Verschlüsselte Kommunikation
- ⚠️ **RLS Required** - Row Level Security in Supabase aktivieren!

### Bekannte Limitierungen

1. **Google OAuth nur** - Andere Provider nicht implementiert
2. **iOS 17+ Required** - Ältere iOS Versionen nicht unterstützt
3. **Internet Required** - Keine Offline-Funktionalität
4. **Safari Redirect** - Kann nicht in-app bleiben (iOS Restriction)

### Nächste Schritte (Roadmap)

#### v0.2.0
- [ ] Apple Sign-In Integration
- [ ] Biometric Authentication (Face ID / Touch ID)
- [ ] Onboarding-Flow für neue User

#### v0.3.0
- [ ] User Profile Editing
- [ ] Avatar Upload
- [ ] Multi-Language Support (Deutsch/Englisch)

#### v1.0.0
- [ ] Push Notifications
- [ ] Dark Mode Support
- [ ] Offline Caching
- [ ] Unit & UI Tests
- [ ] CI/CD Pipeline
- [ ] App Store Release

### Setup-Anforderungen

#### Supabase Dashboard
1. Google Provider aktivieren
2. OAuth Credentials konfigurieren
3. Redirect URL: `supabaseauthtest://oauth-callback`

#### Google Cloud Console
1. OAuth 2.0 Client ID erstellen
2. Application Type: iOS
3. Bundle ID eintragen

#### Xcode
1. Swift Package Dependencies hinzufügen
2. Bundle Identifier anpassen
3. Signing & Capabilities konfigurieren

### Breaking Changes

Keine (Initial Release)

### Deprecated

Keine (Initial Release)

### Security Updates

Keine (Initial Release)

---

## Release Notes Template (für zukünftige Versionen)

```markdown
## [X.Y.Z] - YYYY-MM-DD

### Hinzugefügt
- Neue Features

### Geändert
- Verbesserungen an bestehenden Features

### Korrigiert
- Bug Fixes

### Entfernt
- Removed Features

### Deprecated
- Features die bald entfernt werden

### Sicherheit
- Security Updates
```

---

[0.1.0]: https://github.com/username/iphone_app_test/releases/tag/v0.1.0
