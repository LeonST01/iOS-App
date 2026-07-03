# Stundenzettel

Ein digitales Arbeitszeitkonto: der heutige Tag ist beim Öffnen sofort sichtbar,
Zeiträume werden per Wheel-Picker erfasst, und ein Saldo läuft kumulierend über
die Wochen mit den in den Einstellungen hinterlegten Wochenstunden ab.

## Öffnen

1. `Stundenzettel.xcodeproj` in Xcode 16 oder neuer öffnen.
2. Ein iPhone-Simulator (iOS 17+) als Ziel wählen.
3. Cmd+R.

## Stand (Phase 1 – lokales MVP)

- **Heute**: mehrere Zeiträume pro Tag erfassen (Beginn, Ende, Pause), Tagessumme.
- **Woche**: Tagesübersicht Mo–So sowie kumuliertes Gesamtsaldo als Ring.
- **Einstellungen**: Wochenstunden, Arbeitstage, Startdatum des Arbeitszeitkontos.
- Datenhaltung lokal über SwiftData (noch ohne iCloud-Sync).
- Layouts funktionieren in Hochformat und Querformat.

Noch offen laut Roadmap: iCloud-Sync, Home-Screen-Widget, Erinnerungen, PDF/CSV-Export.

## Hinweis zum App-Icon

`Assets.xcassets/AppIcon.appiconset` enthält aktuell noch kein Bild – Xcode zeigt
dafür einen Platzhalter/Warnhinweis, das Projekt baut aber trotzdem im Simulator.
Icon kann jederzeit im Asset-Editor ergänzt werden.
