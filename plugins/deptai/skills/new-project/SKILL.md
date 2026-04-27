---
name: new-project
description: |
  Legt ein neues Projekt unter `projects/YYYY-MM-DD_[slug]/` an mit standardisierter Struktur (README.md, output/, notes/). Triggert bei Phrasen wie "neues projekt", "starte projekt", "lege ein projekt an", "projektordner", "new project", "projekt anlegen".
metadata:
  version: "1.0.2"
---

# Neues Projekt anlegen

## Schritt 1 — Eckdaten erfassen

Falls noch nicht vom Nutzer angegeben, kurz erfragen:

- **Projekttitel** (1 Satz, sprechend)
- **Ziel** (1–3 Sätze: was soll am Ende rauskommen?)
- **Beteiligte Agents**, falls schon klar (welche Sub-Agents werden voraussichtlich gebraucht?)

Optionale Felder kannst du leer lassen — sie werden im README ergänzt, wenn sie sich konkretisieren.

## Schritt 2 — Slug ableiten

Erzeuge einen kurzen Projekt-Slug aus dem Titel: kebab-case, max. 50 Zeichen, nur Kleinbuchstaben, Zahlen und Bindestriche. Beispiel: aus "Content-Strategie 2026" wird `content-strategie-2026`.

## Schritt 3 — Ordnerstruktur anlegen

Lege die folgende Struktur an. `YYYY-MM-DD` ist das heutige Datum.

```
projects/YYYY-MM-DD_[slug]/
├── README.md
├── output/
│   └── .gitkeep
└── notes/
    └── .gitkeep
```

## Schritt 4 — README schreiben

Inhalt von `README.md`:

```markdown
# [Projekttitel]

| Feld | Wert |
|------|------|
| **Slug** | [slug] |
| **Angelegt** | YYYY-MM-DD |
| **Status** | aktiv |
| **Auftraggeber** | Nutzer |
| **Beteiligte Agents** | [Liste oder leer] |

## Ziel

[Vom Nutzer formuliertes Ziel]

## Deliverables

- [Erwartete Lieferungen, falls bekannt — sonst leer]

## Status & nächste Schritte

YYYY-MM-DD: Projekt angelegt.

## Notizen

[Freies Feld]
```

## Schritt 5 — Bestätigung

Bestätige dem Nutzer den Pfad des neuen Projekts und frage, ob direkt mit dem ersten Auftrag begonnen werden soll. Falls ja, weiter im normalen Auftragslauf — den ersten Schritt führst du als Head of AI persönlich aus oder delegierst an den passenden Sub-Agent.

## Lifecycle-Hinweise (für später)

- **Status pflegen:** bei wichtigen Schritten den Eintrag unter "Status & nächste Schritte" ergänzen (datiert).
- **Status-Wechsel:** `aktiv` → `pausiert` (nicht weiter dran arbeiten) → `abgeschlossen` (Ziel erreicht) → `abgebrochen` (verworfen). Status im README aktualisieren.
- **Abschluss:** Bei `abgeschlossen` oder `abgebrochen` den gesamten Projektordner nach `projects/_archive/` verschieben (Ordner ggf. anlegen). Übertragbare Erkenntnisse vorher in `knowledge/` überführen, indem du den Senior Researcher beauftragst.
