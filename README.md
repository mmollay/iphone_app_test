# Google Auth Test - Native iOS App

🎉 **FUNKTIONIERENDE Google OAuth Implementierung für iOS!**

Eine minimalistische native SwiftUI App die zeigt, wie Google OAuth mit Supabase auf iOS korrekt funktioniert.

## ✅ Was funktioniert

- ✅ Native SwiftUI App (kein Capacitor/WebView Chaos)
- ✅ Google OAuth via Supabase
- ✅ ASWebAuthenticationSession (offizielle iOS OAuth API)
- ✅ Universal Links für Callback (https://beta.habdawas.at/auth-callback-native.html)
- ✅ PKCE Flow (sicher!)
- ✅ Zeigt User-Namen nach Login

## 🏗️ Architektur

### OAuth Flow

```
1. User klickt "Mit Google anmelden"
2. ASWebAuthenticationSession öffnet in-app Safari
3. Google Login
4. Redirect zu: https://beta.habdawas.at/auth-callback-native.html?platform=ios&app=googletest&code=...
5. HTML-Seite erkennt app=googletest Parameter
6. JavaScript redirect zu: googleauthtest://auth/callback?code=...
7. iOS öffnet App via Deep Link
8. App tauscht Code gegen Session: supabase.auth.exchangeCodeForSession()
9. ✅ User ist eingeloggt!
```

### Wichtige Dateien

- **ContentView.swift** - Haupt-UI und OAuth Logic
- **GoogleAuthTestApp.swift** - App Entry Point
- **Info.plist** - URL Scheme Konfiguration (`googleauthtest://`)
- **project.yml** - XcodeGen Projekt-Konfiguration

## 🔑 Konfiguration

### Supabase

```swift
let supabase = SupabaseClient(
    supabaseURL: URL(string: "https://hsbjflixgavjqxvnkivi.supabase.co")!,
    supabaseKey: "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9..."
)
```

### Redirect URL

**WICHTIG:** Die Redirect URL muss direkt auf die HTML-Datei zeigen:

```swift
let redirectUrl = "https://beta.habdawas.at/auth-callback-native.html?platform=ios&app=googletest"
```

**NICHT:** `https://beta.habdawas.at/auth/callback` ← würde von Vercel zur React-App umgeleitet!

### URL Scheme

In `Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array>
      <string>googleauthtest</string>
    </array>
  </dict>
</array>
```

## 🚀 Build & Run

### Voraussetzungen

- Xcode 15+
- iOS 16.0+
- XcodeGen (`brew install xcodegen`)

### Build

```bash
# Projekt generieren
xcodegen generate

# Build für Simulator
xcodebuild -project GoogleAuthTest.xcodeproj \
  -scheme GoogleAuthTest \
  -configuration Debug \
  -destination 'platform=iOS Simulator,name=iPhone 17 Pro' \
  build

# Install im Simulator
xcrun simctl install <SIMULATOR_ID> <PATH_TO_APP>
```

### Für echtes iPhone

```bash
# Build für Device
xcodebuild -project GoogleAuthTest.xcodeproj \
  -scheme GoogleAuthTest \
  -configuration Debug \
  -destination 'platform=iOS,name=iPhone von Martin' \
  -allowProvisioningUpdates \
  build

# Install auf Device
xcrun devicectl device install app \
  --device "iPhone von Martin" \
  <PATH_TO_APP>
```

## 🌐 Server-Seite

Die HTML Callback-Seite auf dem Server muss den `app=googletest` Parameter unterstützen:

**Location:** `https://beta.habdawas.at/auth-callback-native.html`

```javascript
// Determine which deep link scheme to use
const app = urlParams.get('app');
const scheme = (app === 'googletest') ? 'googleauthtest' : 'habdawas';

// Create deep link
const deepLink = scheme + '://auth/callback?' + window.location.search.substring(1);
```

## 🔧 Troubleshooting

### "Invalid API key"
→ Stelle sicher, dass der Supabase ANON Key aktuell ist (siehe `.env` in bazar_bold)

### "Cannot start ASWebAuthenticationSession"
→ `PresentationContextProvider` muss als `@StateObject` gespeichert werden

### Weiße Seite beim OAuth Callback
→ Redirect URL muss direkt zur HTML-Datei zeigen, nicht zu `/auth/callback`

### "Login abgebrochen"
→ User hat den Safari-Dialog abgebrochen oder Google hat den Login abgelehnt

## 📦 Dependencies

```yaml
packages:
  Supabase:
    url: https://github.com/supabase/supabase-swift
    from: 2.5.0
```

## 🎯 Nächste Schritte

- [ ] Session Persistence testen
- [ ] Logout Flow testen
- [ ] Error Handling verbessern
- [ ] In andere Apps integrieren
- [ ] iOS OAuth Client in Google Cloud Console einrichten (optional)

## 📝 Version History

### v1.0.0 - 2025-10-16

🎉 **ERSTE FUNKTIONIERENDE VERSION!**

- ✅ Native SwiftUI App mit Google OAuth
- ✅ ASWebAuthenticationSession Implementation
- ✅ Universal Links Callback
- ✅ PKCE Flow
- ✅ Session Management

## 👏 Credits

Erstellt nach vielen Iterationen und Debugging-Sessions.

**Lessons Learned:**
- `UIApplication.shared.open()` funktioniert NICHT für OAuth
- ASWebAuthenticationSession ist die richtige iOS API
- Google OAuth lehnt Custom URL Schemes ab (außer bei nativen iOS OAuth Clients)
- Universal Links sind der Weg!
- Vercel Rewrites können OAuth Callbacks blockieren
- API Keys müssen aktuell sein 😅

---

**Status:** ✅ FUNKTIONIERT!
**Tested:** iOS Simulator iPhone 17 Pro
**Datum:** 16. Oktober 2025
