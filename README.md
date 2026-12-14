# Motorfest Admin – Android APK

Dieses Projekt ist absichtlich separat. Es verändert **nicht** das bestehende Motorfest-Website-Repository und greift nur auf dessen vorhandene Admin-Webseite zu.

## APK bauen (ohne Android Studio)

1. Erstelle auf GitHub ein **neues** Repository, z. B. `Motorfest-Admin-Android`.
2. Lade den Inhalt dieses ZIP-Archivs in dieses neue Repository hoch (inklusive des Ordners `.github`).
3. Öffne im neuen Repository den Tab **Actions**.
4. Der Workflow **Build Android APK** startet nach dem Push. Alternativ über **Run workflow** starten.
5. Öffne den abgeschlossenen Workflow-Lauf und lade unter **Artifacts** die Datei **Motorfest-Admin-APK** herunter.
6. Entpacke das Artifact. Darin liegt `app-debug.apk`. Übertrage sie auf dein Android-Gerät und installiere sie. Android kann vorher um Erlaubnis bitten, Apps aus dieser Quelle zu installieren.

## Verhalten

- Startet direkt die vorhandene Admin-Seite unter `/admin`.
- Anmeldung und Fahrzeugverwaltung laufen über die bestehende Website und Supabase.
- Internetverbindung erforderlich.
- Es werden keine Supabase-Schlüssel in die APK eingebaut.
- Die App enthält keine neue Admin-Authentifizierung; sie verwendet den bestehenden Login der Website.

## Sicherheit / Hinweise

- Die APK ist ein Debug-Build, nicht im Play Store signiert.
- Nur HTTPS-Seiten werden in der WebView zugelassen.
- Die Website und ihre Datenbank bleiben eigenständig und unverändert.
