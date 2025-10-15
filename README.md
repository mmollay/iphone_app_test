# SupabaseAuthTest - iPhone App

Native iOS App für Google Authentication mit Supabase.

## 📱 Features

- ✅ **Google OAuth 2.0** Authentication via Supabase
- ✅ **SwiftUI** - Moderne, deklarative UI
- ✅ **Native iOS** - Optimiert für iPhone & iPad
- ✅ **Session Management** - Automatische Token-Aktualisierung
- ✅ **Benutzerprofile** - Avatar, Name, E-Mail, Metadaten
- ✅ **OAuth Callback Handling** - Deep Linking Support
- ✅ **Responsive Design** - Portrait & Landscape Support
- ✅ **Error Handling** - Benutzerfreundliche Fehlermeldungen

## 🛠 Technologie-Stack

- **SwiftUI** - iOS 17+
- **Supabase Swift SDK** - v2.5.0+
- **Swift Package Manager** - Dependency Management
- **Xcode 15+** - Development Environment

## 📦 Installation

### 1. Xcode öffnen

```bash
cd /Users/martinmollay/Development/iphone_app_test
open SupabaseAuthTest.xcodeproj
```

Falls das Projekt noch nicht existiert, erstelle es in Xcode:
1. **File** → **New** → **Project**
2. **iOS** → **App**
3. Product Name: `SupabaseAuthTest`
4. Organization Identifier: `com.yourcompany`
5. Interface: **SwiftUI**
6. Language: **Swift**
7. Speichere im Projektordner

### 2. Swift Package Dependencies hinzufügen

In Xcode:
1. **File** → **Add Package Dependencies**
2. URL eingeben: `https://github.com/supabase/supabase-swift.git`
3. Version: **2.5.0** (oder neuer)
4. **Add Package**
5. Wähle **Supabase** Target

### 3. Projekt-Dateien hinzufügen

Füge alle Swift-Dateien aus dem `SupabaseAuthTest` Ordner zum Xcode Projekt hinzu:

**Dateien:**
- `SupabaseAuthTestApp.swift` (Main App)
- `ContentView.swift` (Root View)
- `Views/LoginView.swift`
- `Views/ProfileView.swift`
- `ViewModels/AuthViewModel.swift`
- `Services/SupabaseClient.swift`
- `Models/Config.swift`
- `Resources/ColorExtension.swift`

**Info.plist:**
- Ersetze die Standard Info.plist mit der bereitgestellten Version
- Enthält Supabase Credentials und OAuth URL Scheme

### 4. Supabase Konfiguration

#### In deinem Supabase Dashboard:

1. **Authentication** → **Providers**
2. **Google** aktivieren
3. Google OAuth Credentials hinzufügen:
   - Client ID (von Google Cloud Console)
   - Client Secret
4. **Redirect URLs** hinzufügen:
   ```
   supabaseauthtest://oauth-callback
   ```

#### Google Cloud Console Setup:

1. Gehe zu [Google Cloud Console](https://console.cloud.google.com)
2. Erstelle ein neues Projekt (oder wähle bestehendes)
3. **APIs & Services** → **Credentials**
4. **Create Credentials** → **OAuth 2.0 Client ID**
5. Application Type: **iOS**
6. Bundle ID: `com.yourcompany.SupabaseAuthTest`
7. Kopiere **Client ID** zu Supabase

### 5. Bundle Identifier anpassen

In Xcode:
1. Wähle Projekt in Navigator
2. **Signing & Capabilities**
3. Bundle Identifier: Ändere zu deiner Domain (z.B. `com.deinefirma.SupabaseAuthTest`)
4. Team: Wähle dein Apple Developer Team

## 🚀 App starten

### Im Simulator:

```bash
# In Xcode
Cmd + R
```

Oder wähle:
- Product → Run
- Wähle iPhone Simulator (z.B. iPhone 15 Pro)

### Auf echtem iPhone:

1. iPhone via USB verbinden
2. In Xcode: Wähle dein iPhone als Ziel
3. **Product** → **Run** (Cmd + R)
4. Beim ersten Mal: Auf iPhone **Einstellungen** → **Allgemein** → **VPN & Geräteverwaltung** → Developer App vertrauen

## 📖 Verwendung

### Login Flow:

1. **App öffnen** → Zeigt Login-Bildschirm
2. **"Mit Google anmelden"** klicken
3. Safari öffnet sich mit Google OAuth
4. Google Account auswählen & autorisieren
5. Zurück zur App → Automatischer Login
6. **Profil-Bildschirm** zeigt Benutzerdaten

### Auto-Login:

- Bei erneutem App-Start wird Session automatisch wiederhergestellt
- Kein erneuter Login notwendig

### Logout:

- **Abmelden** Button im Profil
- Bestätigungsdialog
- Session wird gelöscht

## 🏗 Projektstruktur

```
SupabaseAuthTest/
├── SupabaseAuthTest/
│   ├── SupabaseAuthTestApp.swift      # App Entry Point
│   ├── ContentView.swift              # Root View
│   ├── Info.plist                     # App Configuration
│   ├── Views/
│   │   ├── LoginView.swift           # Login Screen
│   │   └── ProfileView.swift         # Profile Screen
│   ├── ViewModels/
│   │   └── AuthViewModel.swift       # Auth State Management
│   ├── Services/
│   │   └── SupabaseClient.swift      # Supabase Client
│   ├── Models/
│   │   └── Config.swift              # Configuration
│   └── Resources/
│       └── ColorExtension.swift      # UI Helpers
├── SupabaseAuthTest.xcodeproj/
├── Package.swift                      # SPM Dependencies
├── README.md
├── CHANGELOG.md
└── VERSION
```

## 🧪 Testing

### Unit Tests:

```swift
// In Xcode
Cmd + U
```

### UI Tests:

Erstelle UI Tests in `SupabaseAuthTestUITests/`:

```swift
func testLoginFlow() throws {
    let app = XCUIApplication()
    app.launch()

    XCTAssertTrue(app.buttons["Mit Google anmelden"].exists)
}
```

## 🔒 Sicherheit

### Info.plist Credentials:

- **SUPABASE_ANON_KEY** ist sicher für Client-Side Nutzung
- Sensible Operationen benötigen Row Level Security (RLS)
- Niemals **SERVICE_ROLE_KEY** im Client verwenden!

### Supabase RLS (Row Level Security):

Aktiviere RLS für alle Tabellen in Supabase:

```sql
-- Beispiel
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can only view their own data"
  ON public.users
  FOR SELECT
  USING (auth.uid() = id);
```

## 📝 Konfiguration anpassen

### Supabase Credentials ändern:

**Info.plist:**
```xml
<key>SUPABASE_URL</key>
<string>https://your-project.supabase.co</string>
<key>SUPABASE_ANON_KEY</key>
<string>your-anon-key-here</string>
```

### URL Scheme ändern:

1. **Info.plist** → CFBundleURLSchemes ändern
2. **AuthViewModel.swift** → `redirectTo` URL anpassen
3. **Supabase Dashboard** → Redirect URL aktualisieren

## 🚀 Deployment

### TestFlight:

1. **Product** → **Archive**
2. **Window** → **Organizer**
3. **Distribute App** → **TestFlight & App Store**
4. Folge dem Wizard

### App Store:

1. Archive erstellen (siehe TestFlight)
2. **Distribute** → **App Store Connect**
3. In App Store Connect: Release konfigurieren

## 🐛 Troubleshooting

### "Cannot find 'Supabase' in scope"

→ Swift Package Dependencies neu laden:
- **File** → **Packages** → **Reset Package Caches**
- Xcode neu starten

### OAuth Callback funktioniert nicht

→ Prüfe:
- URL Scheme in Info.plist korrekt? (`supabaseauthtest`)
- Redirect URL in Supabase eingetragen?
- `onOpenURL` Handler implementiert?

### Build Fehler: "Missing Info.plist"

→ Info.plist zum Target hinzufügen:
- Wähle Datei im Navigator
- **Target Membership** → SupabaseAuthTest aktivieren

### Google Sign-In öffnet nicht

→ Prüfe:
- Google Provider in Supabase aktiviert?
- OAuth Credentials korrekt?
- Internet-Verbindung aktiv?

## 📚 Dokumentation

- [Supabase Swift Docs](https://github.com/supabase/supabase-swift)
- [Supabase Auth Docs](https://supabase.com/docs/guides/auth)
- [SwiftUI Documentation](https://developer.apple.com/documentation/swiftui)
- [OAuth 2.0 for Mobile Apps](https://developers.google.com/identity/protocols/oauth2/native-app)

## 🔄 Updates

### Dependencies aktualisieren:

```bash
# In Xcode
File → Packages → Update to Latest Package Versions
```

### App Version ändern:

**Info.plist:**
```xml
<key>CFBundleShortVersionString</key>
<string>0.2.0</string>
<key>CFBundleVersion</key>
<string>2</string>
```

Siehe `CHANGELOG.md` für Version History.

## 📄 Lizenz

MIT License

## 🙋 Support

Bei Fragen oder Problemen:
- Supabase Discord: https://discord.supabase.com
- GitHub Issues: https://github.com/supabase/supabase-swift/issues

---

**Version:** v0.1.0
**iOS:** 17.0+
**Xcode:** 15.0+
**Swift:** 5.9+
