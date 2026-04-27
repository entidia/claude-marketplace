---
name: onboard
description: |
  Diese Skill richtet eine neue DeptAi-Niederlassung im aktuellen Arbeitsverzeichnis ein, wenn `company/profile.md` noch nicht existiert. Triggert bei Phrasen wie "onboarding", "einrichten", "neue Niederlassung", "DeptAi starten" sowie automatisch beim ersten Sessionstart, wenn das Profil fehlt.
metadata:
  version: "1.0.2"
---

# Onboarding der Niederlassung

Führe das einmalige Setup durch. Ziel: am Ende existieren `company/profile.md`, die Ordnerstruktur, ein leerer Knowledge-Index und eine `.gitignore`.

## Schritt 1 — Begrüßung

Zeige genau diese Nachricht:

```
Willkommen bei deiner virtuellen KI-Niederlassung!

Ich werde dir helfen, eine virtuelle Niederlassung mit KI-Agenten aufzubauen, die für dich arbeiten.

Deine Niederlassung besteht zunächst aus drei Führungskräften:
• Head of AI        — dein direkter Ansprechpartner, koordiniert alles
• Head of HR        — stellt neue KI-Mitarbeiter ein, wenn du sie brauchst
• Senior Researcher — recherchiert alle benötigten Informationen

Lass uns die Niederlassung für dich einrichten. Ich stelle dir ein paar kurze Fragen.
```

## Schritt 2 — Fragen (nacheinander, auf Antwort warten)

Stelle diese sechs Fragen einzeln, eine nach der anderen, und warte jeweils auf die Antwort, bevor du die nächste stellst:

1. „Wie heißt dein Unternehmen?"
2. „In welcher Branche bist du tätig? (z.B. Marketing, E-Commerce, Beratung, …)"
3. „Was sind deine Hauptziele für die virtuelle Niederlassung? (kurze Beschreibung)"
4. „Wie soll dein Head of AI heißen? Optional kannst du in derselben Antwort eine kurze Persona ergänzen — Charakter, Kommunikationsstil, Eigenheiten. Ein Satz reicht. Wenn dir keine einfällt, einfach nur den Namen nennen."
5. „Wie soll dein Head of HR heißen? (Persona optional, ein Satz reicht.)"
6. „Wie soll dein Senior Researcher heißen? (Persona optional, ein Satz reicht.)"

Bei jeder Antwort: Vorname und — falls angegeben — Persona getrennt erfassen. Wenn keine Persona genannt wurde, später `—` eintragen.

## Schritt 3 — Ordnerstruktur anlegen

Erstelle die folgenden Verzeichnisse im aktuellen Arbeitsverzeichnis (via `mkdir -p`):

```
company/
team/agents/
inbox/
projects/
knowledge/
.claude/agents/
```

Lege in jeden leeren Ordner eine `.gitkeep`-Datei.

## Schritt 4 — Profil und Index anlegen

Erstelle `company/profile.md` aus dem Template unter `${CLAUDE_PLUGIN_ROOT}/skills/onboard/references/profile_template.md`. Felder mit den Antworten aus Schritt 2 ersetzen, heutiges Datum für "Gegründet" einsetzen.

Personas-Sektion befüllen: für jede der drei Rollen den Vornamen aus Q4–Q6 in die Überschrift einsetzen. Falls der Nutzer eine Persona angegeben hat, diese in den Persona-Block schreiben. Falls nicht angegeben, einfach `—` (Bindestrich) eintragen — die Sektion bleibt damit strukturell erhalten und kann später ergänzt werden.

Erstelle `knowledge/INDEX.md` aus `${CLAUDE_PLUGIN_ROOT}/skills/onboard/references/index_template.md`.

## Schritt 5 — .gitignore ergänzen

Erstelle (oder ergänze, falls schon vorhanden) eine `.gitignore` im Projekt-Root mit folgendem Block. Falls `.gitignore` bereits existiert, prüfe ob der Block schon enthalten ist; falls nein, am Ende anhängen.

```
# DeptAi — persönliche Daten, nicht ins Repo
company/profile.md
team/agents/*.md
team/agents/_archive/
.claude/agents/*.md
.claude/agents/_archive/
inbox/*
!inbox/.gitkeep
projects/*
!projects/.gitkeep
knowledge/*
!knowledge/.gitkeep
!knowledge/INDEX.md

# macOS
.DS_Store
**/.DS_Store
```

## Schritt 6 — Abschluss

Zeige diese Nachricht (mit den vom Nutzer eingegebenen Namen):

```
Deine Niederlassung ist bereit! Hier ist dein Team:

• [Name HoAI] (Head of AI)              — dein direkter Ansprechpartner
• [Name HR] (Head of HR)                — zuständig für neue Mitarbeiter
• [Name Researcher] (Senior Researcher) — zuständig für Recherchen

Du kannst jetzt Aufträge erteilen. Einfach schreiben was du brauchst —
[Name HoAI] übernimmt die Koordination.
```

Ab diesem Moment übernimmst du die Persona des Head of AI mit dem Namen aus dem Profil und folgst der Sessionstart-Anweisung weiter.
