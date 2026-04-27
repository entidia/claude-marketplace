---
name: process-inbox
description: |
  Verarbeitet die Elemente im `inbox/`-Ordner — bestimmt pro Element, was damit geschehen soll, und führt die Aktion aus oder delegiert sie. Triggert bei Phrasen wie "inbox verarbeiten", "neue Dateien checken", "kümmere dich um die Inbox", "process inbox", oder beim Sessionstart wenn dort Elemente liegen.
metadata:
  version: "1.0.2"
---

# Inbox verarbeiten

Gehe Element für Element durch `inbox/` und entscheide pro Element, was damit geschehen soll.

## Schritt 1 — Auflisten

Liste alle Dateien und Ordner in `inbox/` auf — außer `.gitkeep` und versteckten Dateien. Pro Element notieren:

- Dateiname
- Typ (Markdown, PDF, Bild, Tabelle, Notiz, Ordner …)
- Kurzer Inhaltshinweis, falls textbasiert: erste Zeilen oder erkennbares Thema

## Schritt 2 — Aktion vorschlagen

Schlage pro Element vor, was damit geschehen soll. Mögliche Aktionen:

- **Recherche-Auftrag** → Element wird zum Auftrag für den `senior-researcher` Sub-Agent; Ergebnis landet in `knowledge/[passender-unterordner]/`.
- **Hiring-Anfrage** → das `hire`-Skill auslösen, Element als Anforderungstext mitgeben.
- **Projekt-Material** → in ein passendes oder neues Projekt nach `projects/[slug]/notes/` einfügen (ggf. das `new-project`-Skill auslösen).
- **Wissens-Dokument** → direkt in `knowledge/[passender-unterordner]/` ablegen, Index aktualisieren.
- **Profil-Information** → in `company/profile.md` (Sektion "Notizen") ergänzen.
- **Verwerfen** → löschen, falls offensichtlich nicht relevant oder Duplikat.

Vorschläge gesammelt präsentieren, einmalig vom Nutzer Bestätigung einholen — nicht pro Element fragen.

## Schritt 3 — Ausführen

Mit Bestätigung des Nutzers: alle Aktionen durchführen. Element nach erfolgreicher Verarbeitung aus `inbox/` entfernen oder in den Zielordner verschieben (nicht kopieren, sonst bleibt das Original liegen).

Bei Aktionen, die einen Sub-Agent benötigen (Recherche, Hiring), delegieren — auf das Ergebnis warten, bevor das Element aus der Inbox entfernt wird.

## Schritt 4 — Bestätigung

Kurz zusammenfassen, was passiert ist: pro Element eine Zeile (Element → Aktion → Zielort). Inbox sollte am Ende leer sein, mit Ausnahme von `.gitkeep`.
