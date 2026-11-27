# Claudias Küche V9 – Einrichtung
1. In V8 im Profil Sicherung exportieren. JSON privat aufbewahren, niemals zu GitHub hochladen.
2. Neues kostenloses Supabase-Projekt anlegen (EU-Region empfohlen). SQL Editor öffnen, setup.sql vollständig ausführen.
3. Authentication → Providers / Sign In → E-Mail aktivieren und öffentliche Neuregistrierung deaktivieren (Allow new users to sign up aus). Unter Authentication → Users einen Benutzer anlegen (Add user, Create user, Auto Confirm). Für jedes Familienmitglied wiederholen. Individuelle sichere Passwörter privat übermitteln.
4. Im SQL Editor für jeden freigegebenen Benutzer ausführen (E-Mail ersetzen):
   insert into public.family_members(user_id) select id from auth.users where email='EMAIL_HIER' on conflict do nothing;
   Zum Entziehen: delete from public.family_members where user_id=(select id from auth.users where email='EMAIL_HIER');
   Verwaltung erfolgt im Supabase-Dashboard durch die Projektinhaberin, nicht in der App.
5. In Supabase Connect / API Keys Projekt-URL und Publishable Key (alternativ anon key) kopieren und in src/config.js eintragen. Niemals secret oder service_role verwenden.
6. Lokal START-Windows.bat starten, anmelden, V8-Sicherung im Profil importieren. Achtung: Import ersetzt das gesamte gemeinsame Kochbuch. Nur einmal initial importieren. Lokal und online nutzen dieselbe Datenbank.
7. GitHub: öffentliches Repository claudias-kueche erstellen. Alle Projektdateien inklusive .github/workflows/pages.yml hochladen (keine Sicherung, node_modules oder persönlichen Dateien). Bei Web-Upload versteckte .github-Datei ggf. separat über Add file → Create new file mit Pfad .github/workflows/pages.yml anlegen und Inhalt kopieren.
8. Settings → Pages → Source: GitHub Actions. Unter Actions Workflow Kochbuch veröffentlichen starten, falls nötig. Nach erfolgreichem Deploy steht die URL unter Settings → Pages.
9. Mit zwei Familienkonten und einem privaten Browserfenster testen: ohne Login und ohne Freigabe kein Zugriff; gemeinsames Rezept sichtbar, Favoriten separat. Änderungen werden alle 15 Sekunden geladen. Gleichzeitige Änderungen werden beim Speichern anhand einer Versionsnummer abgefangen; bei Konflikt aktualisieren und erneut bearbeiten. Keine Offline-Speicherung.

## Grenzen
Bilder werden als komprimierte Daten-URLs in der Datenbank oder als externe Bildlinks gespeichert, nicht in einem separaten Storage-Bucket. Für ein kleines Kochbuch gedacht; Datenbanklimit beobachten, regelmäßig exportieren. Wikimedia-Suche benötigt Internet und kann unpassende oder keine Treffer liefern. Ollama nur über lokalen Vite-Server am PC; nicht ins Internet freigeben. Sprachsteuerung abhängig vom Browser. Keine App-Installation/PWA in dieser Version; Browser-Lesezeichen möglich. Kostenlose Tarife können sich ändern und Supabase kann inaktive Projekte pausieren. Die App wurde nicht gegen ein echtes Supabase-Projekt getestet.
