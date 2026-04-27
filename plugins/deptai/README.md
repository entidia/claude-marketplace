# DeptAi — Virtuelle KI-Niederlassung

Ein Plugin für Claude Code (und Cowork), das dir mit wenigen Schritten eine eigene virtuelle Niederlassung mit KI-Agenten einrichtet — direkt in deinem Projektordner.

## Was es macht

Nach der Installation und beim ersten Start im gewünschten Arbeitsordner führt dich das Plugin durch ein kurzes Onboarding. Am Ende hast du ein Team aus drei Führungskräften:

- **Head of AI** — dein direkter Ansprechpartner. Nimmt Aufträge entgegen, koordiniert, präsentiert Ergebnisse, verwaltet Projekte.
- **Head of HR** — stellt neue KI-Spezialisten ein, wenn du sie brauchst, und verwaltet das Team.
- **Senior Researcher** — recherchiert Informationen, prüft Quellen, dokumentiert strukturiert.

Du gibst dem Head of AI Aufträge in deinen Worten — er entscheidet, wer im Team das übernimmt, und liefert dir das Ergebnis. Fehlt eine Expertise? Der Head of HR stellt einen passenden Spezialisten ein.

## Komponenten (Überblick)

Das Plugin enthält:

- **6 Skills** — `onboard`, `hire`, `fire`, `process-inbox`, `new-project`, `status`. Jede Skill kann der Head of AI selbst auslösen oder du benennst sie direkt.
- **2 Sub-Agents** — `head-of-hr` und `senior-researcher`. Werden bei Bedarf vom Head of AI im Hintergrund aktiviert.
- **1 SessionStart-Hook** — sorgt dafür, dass beim Start jeder Sitzung das Profil und die Inbox geprüft werden und du sauber begrüßt wirst.

## Installation

DeptAi unterstützt beide Claude-Plugin-Hosts: die Desktop-App **Claude Cowork** (über eine gebündelte `.plugin`-Datei) und das CLI-Tool **Claude Code** (über das Marketplace-System). Beide Pfade benutzen unter der Haube die gleiche Plugin-Struktur — nur die Auslieferung unterscheidet sich.

### Variante A — Claude Cowork (Desktop-App)

In Cowork wird das Plugin als ZIP-Archiv des Plugin-Ordners verteilt. Manche Upload-Flows erwarten dafür die Endung `.plugin`; der Inhalt ist identisch.

1. **`.plugin`-Datei beziehen**
   - Entweder die fertige Datei aus einer Bezugsquelle herunterladen, oder selbst aus diesem Repo bauen:

     ```bash
     ./scripts/package-plugin.sh deptai
     ```

     Die Datei `dist/deptai.zip` ist das installierbare Plugin-Archiv. Falls Cowork eine `.plugin`-Endung erwartet, kann dasselbe Archiv mit dieser Endung hochgeladen werden.

2. **Plugin in Cowork installieren**
   - Doppelklick auf die `.plugin`-Datei. Cowork zeigt eine Vorschau mit Name, Version, Komponenten (Skills, Sub-Agents, Hook).
   - Auf **„Installieren"** klicken. Das Plugin steht ab sofort in jeder Cowork-Session zur Verfügung.

3. **Niederlassungs-Ordner anlegen und mounten**
   - In Cowork einen leeren Ordner für die Niederlassung als Workspace mounten — entweder über die Sidebar **„Ordner auswählen"** oder direkt einen neuen Ordner anlegen lassen (z.B. `~/MeineFirma-AI`).

4. **Erste Session starten**
   - Beim ersten Sessionstart in dem leeren Ordner erkennt der `SessionStart`-Hook, dass noch kein `company/profile.md` existiert, und triggert automatisch das `onboard`-Skill.
   - Die sechs Onboarding-Fragen beantworten — Niederlassung steht.

> **Update / Deinstallation:** über die Plugin-Verwaltung in den Cowork-Einstellungen. Eine neue `.plugin`-Datei kann eine ältere Version durch erneutes Öffnen ersetzen.

### Variante B — Claude Code (CLI)

Claude Code installiert Plugins aus einem **Marketplace**. Dieses Repository enthält den Marketplace-Wrapper unter `.claude-plugin/marketplace.json` und das Plugin unter `plugins/deptai/`.

#### B1 — Aus einem Git-Repository (empfohlen)

Wenn das Plugin in einem Git-Repo veröffentlicht ist, das eine `.claude-plugin/marketplace.json` enthält:

1. **Marketplace registrieren** (in einer laufenden Claude-Code-Session):

   ```
   /plugin marketplace add <owner>/<repo>
   ```

   Beispiel: `/plugin marketplace add entidia/claude-marketplace`. Vollständige HTTPS- oder Git-URLs funktionieren ebenfalls.

2. **Plugin installieren**:

   ```
   /plugin install deptai@entidia-marketplace
   ```

   Alternativ den interaktiven Browser nutzen: `/plugin` → `deptai` auswählen → Enter.

3. **In den Niederlassungs-Ordner wechseln und Claude Code starten**:

   ```bash
   mkdir -p ~/MeineFirma-AI && cd ~/MeineFirma-AI
   claude
   ```

4. **Onboarding läuft automatisch**: der `SessionStart`-Hook erkennt das fehlende Profil und startet das `onboard`-Skill — sechs Fragen, fertig.

#### B2 — Aus einem lokalen Ordner

Wenn du dieses Repo lokal geklont hast und ohne Git-Hosting installieren willst, registriere den Repository-Root als Marketplace:

```
/plugin marketplace add /pfad/zum/claude-marketplace
/plugin install deptai@entidia-marketplace
```

Ab dann wie unter B1 weiter (Niederlassungs-Ordner anlegen, `claude` starten, Onboarding läuft automatisch).

#### Updates und Deinstallation in Claude Code

| Aktion | Befehl |
|--------|--------|
| Marketplace-Liste aktualisieren | `/plugin marketplace update` |
| Plugin deinstallieren | `/plugin uninstall deptai` |
| Plugin-Übersicht / Verwaltung | `/plugin` |

> **Tipp für CLI-Nutzer:** Skills lassen sich auch direkt als Slash-Command aufrufen — `/onboard`, `/hire`, `/fire`, `/status`, `/process-inbox`, `/new-project`. Im Normalbetrieb ist das nicht nötig, weil der Head of AI passende Skills selbst auslöst.

### Erste Schritte nach der Installation (gilt für beide Varianten)

Nach dem Onboarding sprichst du in normaler Sprache mit dem Head of AI — er nimmt Aufträge entgegen und delegiert intern an Senior Researcher, Head of HR oder eingestellte Spezialisten. Beispiele dazu siehe [Nutzung](#nutzung).

## Nutzung

Nach dem Onboarding läuft alles über normale Konversation. Beispiele:

- *„Recherchiere die fünf größten Wettbewerber in meiner Branche."* → Head of AI delegiert an den Senior Researcher.
- *„Wir brauchen jemanden für SEO."* → Head of AI beauftragt den Head of HR mit der Einstellung.
- *„Was läuft gerade?"* → Head of AI ruft das `status`-Skill auf und gibt dir den Überblick.
- *„Verarbeite die Inbox."* → Triage der Inbox-Elemente mit Vorschlägen pro Stück.
- *„Lege ein Projekt für die Q3-Content-Strategie an."* → Neuer Projektordner unter `projects/`.

Du kannst Skills auch direkt benennen (`/onboard`, `/hire`, `/status`, …) — meistens ist das aber gar nicht nötig.

## Ordnerstruktur (entsteht beim Onboarding)

```
company/profile.md       — dein Unternehmensprofil
team/agents/             — eingestellte Spezialisten
.claude/agents/          — Sub-Agent-Definitionen für Claude Code
inbox/                   — neue Aufträge, Dateien, Notizen ablegen
projects/                — laufende und abgeschlossene Projekte
knowledge/               — Recherchen, Wissen, Index
  market/                — Markt- und Wettbewerbsrecherchen
  briefings/             — Ad-hoc-Recherchen
  hiring/                — Anforderungsanalysen für Einstellungen
  INDEX.md               — Gesamtindex
```

Das Plugin legt eine `.gitignore` an, die deine persönlichen Daten (Profil, eingestellte Agents, Inbox, Projekte, Recherchen) vom Repo ausschließt.

## Optional: bessere Recherche-Tools

Der Senior Researcher nutzt standardmäßig die in Claude Code eingebauten Tools `WebSearch` und `WebFetch`. Wenn du qualitativ hochwertigere Recherche willst, kannst du einen spezialisierten Research-MCP einbinden. Das Plugin selbst lädt **keinen** MCP automatisch — du entscheidest.

Empfohlene Optionen:

**Exa** — semantische Suche, liefert Textpassagen statt nur Links. Gut für inhaltliche Tiefenrecherche. Kostenloser Tier unter [exa.ai](https://exa.ai).

**Tavily** — speziell für KI-Agenten optimierte Websuche, breite Abdeckung. Gut für Übersichts- und Markt-Recherchen. Kostenloser Tier unter [tavily.com](https://tavily.com).

So bindest du einen ein:

1. Lege im Projekt-Root eine `.mcp.json` an (oder ergänze eine bestehende):

   ```json
   {
     "mcpServers": {
       "exa": {
         "command": "npx",
         "args": ["-y", "exa-mcp-server"],
         "env": {
           "EXA_API_KEY": "DEIN_KEY_HIER"
         }
       }
     }
   }
   ```

   Für Tavily entsprechend mit `"tavily"` als Schlüssel und Paketname `tavily-mcp` plus `TAVILY_API_KEY`.

2. Beim nächsten Start lädt Claude Code den MCP automatisch. Der Senior Researcher nutzt ihn dann bevorzugt vor den eingebauten Tools.

> **Hinweis:** Die genauen Paketnamen können sich ändern. Bei Installationsproblemen die offiziellen Anleitungen unter [docs.exa.ai](https://docs.exa.ai) bzw. [docs.tavily.com](https://docs.tavily.com) prüfen.

## Lizenz

MIT — frei nutzbar, anpassbar und weitergebbar.
