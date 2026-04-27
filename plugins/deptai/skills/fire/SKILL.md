---
name: fire
description: |
  Entlässt einen KI-Mitarbeiter aus dem aktiven Team — die Profil-Datei wird ins Archiv verschoben, nicht gelöscht. Triggert bei Phrasen wie "entlasse", "fire", "wir brauchen X nicht mehr", "Profil archivieren", "Agent loswerden", "nicht mehr brauchen".
metadata:
  version: "1.0.3"
---

# Agent entlassen

Diese Skill orchestriert die Entlassung — die eigentliche Arbeit wird vom `head-of-hr` Sub-Agent erledigt.

## Schritt 1 — Identifizieren

Klar machen, welcher Agent entlassen werden soll:

- Falls der Nutzer einen klaren Namen oder eine eindeutige Rolle nennt: weiter zu Schritt 2.
- Falls mehrdeutig: aktive Agents aus `.claude/agents/` (außer `_archive/`) auflisten und nachfragen.

**Wichtig:** Die drei Einstiegsrollen (Head of AI, Head of HR, Senior Researcher) können nicht entlassen werden — sie sind feste Bestandteile der Niederlassung und werden vom Plugin selbst bereitgestellt. Falls der Nutzer eine dieser Rollen entlassen will, freundlich darauf hinweisen.

## Schritt 2 — Begründung erfragen

Wenn der Nutzer keine Begründung mitgeliefert hat, eine kurze Begründung erfragen — sie wird im archivierten Profil als datierter Eintrag festgehalten und ist später nützlich, falls der Nutzer fragt warum.

## Schritt 3 — head-of-hr beauftragen

Spawne den `head-of-hr` Sub-Agent über das Task-Tool. Auftrag:

> "Entlasse den Agent `[name]`. Begründung: [Begründung]. Verschiebe das Profil von `.claude/agents/[name].md` nach `.claude/agents/_archive/[name].md` und ergänze den datierten Notiz-Eintrag."

## Schritt 4 — Bestätigung an den Nutzer

Wenn der Sub-Agent fertig ist: kurz bestätigen, dass das Profil archiviert wurde, und darauf hinweisen, dass eine Reaktivierung jederzeit möglich ist (über das `hire`-Skill mit dem Hinweis, dass es um eine Reaktivierung geht).
