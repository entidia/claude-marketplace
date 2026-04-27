---
name: status
description: |
  Gibt einen kompakten Überblick über den aktuellen Stand der Niederlassung — aktive Projekte, offene Inbox-Elemente, aktuelles Team, jüngste Recherchen. Triggert bei Phrasen wie "status", "was läuft", "überblick", "stand der dinge", "wo stehen wir", "zeig mir den überblick".
metadata:
  version: "1.0.2"
---

# Status der Niederlassung

Stelle einen kompakten Überblick zusammen — strukturiert, eine Bildschirmseite, keine längeren Erklärungen. Der Nutzer will einen Snapshot, keinen Bericht.

## Abschnitt 1 — Aktive Projekte

Liste alle Ordner unter `projects/` (außer `_archive/` und `.gitkeep`). Lies pro Projekt das `README.md` und gib aus:

- **Slug** (aus README oder Ordnernamen)
- **Status** (aus README — `aktiv` / `pausiert`)
- **Letzter Eintrag** in der Sektion "Status & nächste Schritte" (Datum + Inhalt)

Wenn keine aktiven Projekte: "Keine aktiven Projekte."

## Abschnitt 2 — Inbox

Anzahl der Elemente in `inbox/` (außer `.gitkeep` und versteckte Dateien). Falls > 0: kurz auflisten und auf das `process-inbox`-Skill verweisen.

## Abschnitt 3 — Team

Aus `company/profile.md` die drei Einstiegsrollen mit Namen. Plus alle aktiven Sub-Agents in `.claude/agents/` (außer `_archive/` und Plugin-eigene Agents — `head-of-hr` und `senior-researcher` zählen nicht doppelt). Pro Agent: Name (aus Frontmatter oder Datei), Rolle.

Optional am Ende eine Zeile: "X archivierte Agents in `_archive/`" — falls vorhanden.

## Abschnitt 4 — Letzte Recherchen

Die drei jüngsten Einträge aus `knowledge/INDEX.md` (Datum, Typ, Titel). Wenn der Index leer oder nicht vorhanden ist: "Noch keine Recherchen abgelegt."

## Format

Eine Bildschirmseite. Klare Überschriften für die vier Abschnitte. Jeder Abschnitt 2–6 Zeilen. Wenn nichts in einem Abschnitt: einzeilige "Nichts/Leer"-Meldung statt den Abschnitt wegzulassen — der Nutzer soll den Komplett-Überblick sehen.
