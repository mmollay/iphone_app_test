# Xcode Projekt Setup Anleitung

## 🚀 Schnellstart

### Schritt 1: Neues Xcode Projekt erstellen

1. **Xcode öffnen**
2. **File** → **New** → **Project** (Cmd + Shift + N)
3. **iOS** Tab wählen
4. **App** Template auswählen
5. **Next** klicken

### Schritt 2: Projekt konfigurieren

Trage folgende Werte ein:

| Feld | Wert |
|------|------|
| Product Name | `SupabaseAuthTest` |
| Team | Dein Apple Developer Team |
| Organization Identifier | `com.yourcompany` (ersetze mit deiner Domain) |
| Bundle Identifier | `com.yourcompany.SupabaseAuthTest` |
| Interface | **SwiftUI** |
| Language | **Swift** |
| Storage | **None** |
| Include Tests | ✅ (Optional) |

**Save to:** `/Users/martinmollay/Development/iphone_app_test/`

⚠️ **WICHTIG:** Wähle den existierenden `iphone_app_test` Ordner als Speicherort!

### Schritt 3: Swift Package Dependencies hinzufügen

1. In Xcode: **File** → **Add Package Dependencies**
2. In der Suchleiste eingeben:
   ```
   https://github.com/supabase/supabase-swift.git
   ```
3. **Dependency Rule**: "Up to Next Major Version" → `2.5.0`
4. **Add Package** klicken
5. In der Package-Liste **Supabase** auswählen
6. **Add Package** bestätigen

### Schritt 4: Standard-Dateien löschen

Im Xcode Project Navigator:

1. **Rechtsklick** auf `ContentView.swift` (die automatisch generierte)
2. **Delete** → **Move to Trash**
3. **Rechtsklick** auf `SupabaseAuthTestApp.swift` (die automatisch generierte)
4. **Delete** → **Move to Trash**

### Schritt 5: Unsere Dateien hinzufügen

#### 5.1 Ordnerstruktur erstellen

1. **Rechtsklick** auf `SupabaseAuthTest` Ordner im Navigator
2. **New Group** → Name: `Views`
3. Wiederhole für:
   - `ViewModels`
   - `Services`
   - `Models`
   - `Resources`

#### 5.2 Dateien zum Projekt hinzufügen

**Methode A: Drag & Drop (Einfacher)**

1. Öffne Finder
2. Navigiere zu `/Users/martinmollay/Development/iphone_app_test/SupabaseAuthTest/SupabaseAuthTest/`
3. Ziehe alle Dateien/Ordner in den Xcode Navigator
4. Im Dialog:
   - ✅ **Copy items if needed**
   - ✅ **Create groups**
   - ✅ **Add to target: SupabaseAuthTest**

**Methode B: Add Files (Präziser)**

1. **Rechtsklick** auf `SupabaseAuthTest` → **Add Files to "SupabaseAuthTest"...**
2. Navigiere zu deinem Projektordner
3. Wähle alle `.swift` Dateien
4. **Options**:
   - ✅ **Copy items if needed**
   - ✅ **Create groups**
   - Target: ✅ **SupabaseAuthTest**
5. **Add** klicken

#### 5.3 Info.plist ersetzen

1. **Finde** die automatisch generierte `Info.plist` im Navigator
2. **Rechtsklick** → **Delete** → **Move to Trash**
3. **Rechtsklick** auf `SupabaseAuthTest` → **Add Files to "SupabaseAuthTest"...**
4. Wähle unsere `Info.plist` aus dem Projektordner
5. **Options**:
   - ✅ **Copy items if needed**
   - ✅ **Add to target: SupabaseAuthTest**
6. **Add** klicken

### Schritt 6: Build Settings konfigurieren

1. Wähle **Projekt** (blaues Icon) im Navigator
2. Wähle **Target**: SupabaseAuthTest
3. **Info** Tab

#### Info.plist File Location

Stelle sicher, dass die richtige Info.plist verwendet wird:
- **Custom iOS Target Properties** sollte unsere Info.plist anzeigen

### Schritt 7: Bundle Identifier prüfen

1. **Target** → **SupabaseAuthTest** wählen
2. **Signing & Capabilities** Tab
3. **Bundle Identifier**: Prüfe/ändere zu `com.yourcompany.SupabaseAuthTest`
4. **Team**: Wähle dein Apple Developer Team

### Schritt 8: Build testen

1. **Product** → **Clean Build Folder** (Cmd + Shift + K)
2. **Product** → **Build** (Cmd + B)

Wenn der Build erfolgreich ist: ✅ Perfekt!

## 🐛 Häufige Probleme

### "Cannot find 'Supabase' in scope"

**Lösung:**
1. **File** → **Packages** → **Reset Package Caches**
2. Xcode schließen und neu öffnen
3. **Product** → **Clean Build Folder**
4. **Product** → **Build**

### "Missing Info.plist"

**Lösung:**
1. Finde `Info.plist` im Projekt Navigator
2. **File Inspector** öffnen (Cmd + Opt + 1)
3. **Target Membership**: ✅ SupabaseAuthTest

### "Ambiguous use of 'Config'"

**Lösung:**
- Stelle sicher, dass nur EINE `Config.swift` im Projekt ist
- Lösche doppelte Dateien

### Build Fehler: "No such module 'Supabase'"

**Lösung:**
1. **File** → **Packages** → **Update to Latest Package Versions**
2. Warte bis Download abgeschlossen
3. **Product** → **Clean Build Folder**
4. **Product** → **Build**

## 📱 App im Simulator testen

### Simulator starten

1. **Wähle Simulator** in der Toolbar:
   - Empfohlen: `iPhone 15 Pro` oder `iPhone 14 Pro`
2. **Product** → **Run** (Cmd + R)

### Was passiert beim ersten Start:

1. ✅ **App startet** → Zeigt Gradient-Hintergrund
2. ✅ **LoadingView** → Kurzes "Initialisiere..."
3. ✅ **LoginView** → Google Login Button erscheint
4. ❌ **Google Login funktioniert noch nicht!**

**Warum?** → Supabase Google Provider muss noch konfiguriert werden!

## ⚙️ Supabase Konfiguration

### Im Supabase Dashboard:

1. Gehe zu [https://supabase.com/dashboard](https://supabase.com/dashboard)
2. Wähle dein Projekt: `hsbjflixgavjqxvnkivi`
3. **Authentication** → **Providers**
4. **Google** → **Enable**

#### Google OAuth Credentials:

Du benötigst:
- **Client ID** (von Google Cloud Console)
- **Client Secret** (von Google Cloud Console)

#### Redirect URLs konfigurieren:

Füge hinzu:
```
supabaseauthtest://oauth-callback
```

### Google Cloud Console Setup:

1. Gehe zu [Google Cloud Console](https://console.cloud.google.com)
2. Erstelle Projekt (oder wähle bestehendes)
3. **APIs & Services** → **Credentials**
4. **Create Credentials** → **OAuth 2.0 Client ID**
5. **Application Type**: `iOS`
6. **Bundle ID**: `com.yourcompany.SupabaseAuthTest`
7. **Create** → Kopiere **Client ID**
8. Trage Client ID in Supabase ein

## 🎯 App auf echtem iPhone testen

### Voraussetzungen:

- Apple Developer Account (kostenlos für Testing)
- iPhone mit iOS 17+
- USB-Kabel

### Setup:

1. **iPhone mit Mac verbinden** (USB)
2. **iPhone entsperren**
3. "Computer vertrauen?" → **Vertrauen**
4. In Xcode: Wähle **dein iPhone** in der Toolbar
5. **Product** → **Run** (Cmd + R)

### Beim ersten Mal:

**Xcode Fehler:** "Developer Mode disabled"

**Lösung auf iPhone:**
1. **Einstellungen** → **Datenschutz & Sicherheit**
2. **Entwicklermodus** → **Aktivieren**
3. iPhone neu starten
4. Erneut in Xcode: **Run**

**Xcode Fehler:** "Untrusted Developer"

**Lösung auf iPhone:**
1. **Einstellungen** → **Allgemein**
2. **VPN & Geräteverwaltung**
3. Deine Developer App → **Vertrauen**

### ✅ Google Login testen:

1. App auf iPhone öffnet sich
2. **"Mit Google anmelden"** klicken
3. Safari öffnet sich
4. Google Account auswählen
5. "Zugriff erlauben?"
6. Zurück zur App → **Profil wird angezeigt!** 🎉

## 📂 Finale Projektstruktur in Xcode

```
SupabaseAuthTest
├── SupabaseAuthTest
│   ├── SupabaseAuthTestApp.swift
│   ├── ContentView.swift
│   ├── Info.plist
│   ├── Views
│   │   ├── LoginView.swift
│   │   └── ProfileView.swift
│   ├── ViewModels
│   │   └── AuthViewModel.swift
│   ├── Services
│   │   └── SupabaseClient.swift
│   ├── Models
│   │   └── Config.swift
│   └── Resources
│       └── ColorExtension.swift
├── SupabaseAuthTestTests
│   └── (Optionale Tests)
└── Packages
    └── Supabase (Dependency)
```

## 🔄 Änderungen vornehmen

### Swift Code bearbeiten:

1. Datei im Navigator auswählen
2. Bearbeiten
3. **Cmd + S** zum Speichern
4. **Cmd + R** zum Testen

### Auto-Vervollständigung nutzen:

- Tippe `auth.` → Xcode schlägt Methoden vor
- **Esc** → Zeigt alle Vorschläge

### SwiftUI Preview nutzen:

In Views (z.B. LoginView.swift):

1. Klicke **Resume** im Preview Panel (rechts)
2. Live-Vorschau der View!
3. Änderungen → Automatisches Update

## 🎨 UI Anpassungen

### Farben ändern:

`ColorExtension.swift` nutzt Hex-Farben:

```swift
Color(hex: "667eea")  // Lila
Color(hex: "764ba2")  // Dunkel-Lila
```

Ändere zu eigenen Farben:
```swift
Color(hex: "FF5733")  // Orange
Color(hex: "3498DB")  // Blau
```

### Texte anpassen:

**LoginView.swift:**
```swift
Text("Mit Google anmelden")
// Ändere zu:
Text("Google Login")
```

**ProfileView.swift:**
```swift
Text("📱 iPhone App Test")
// Ändere zu:
Text("Meine App")
```

## 🚀 Nächste Schritte

Nach erfolgreichem Setup:

1. ✅ **Teste Google Login** auf echtem iPhone
2. ✅ **Customize UI** nach deinen Wünschen
3. ✅ **Erweitere Features** (siehe CHANGELOG.md Roadmap)
4. ✅ **Deploy zu TestFlight** für Beta-Tester

## 📚 Weiterführende Links

- [SwiftUI Tutorial](https://developer.apple.com/tutorials/swiftui)
- [Supabase Swift Docs](https://github.com/supabase/supabase-swift)
- [Xcode Help](https://developer.apple.com/documentation/xcode)

---

**Version:** 0.1.0
**Letzte Aktualisierung:** 2025-10-15
**Xcode Version:** 15.0+
**iOS Version:** 17.0+
