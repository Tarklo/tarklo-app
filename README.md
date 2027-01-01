<p align="center">
  <img src="assets/brand/tarklo-lockup.svg" alt="Tarklo" height="64" />
</p>

<h3 align="center">A multi-agent AI copilot for Indian classrooms</h3>

<p align="center">
  <b>Folio</b> runs the teacher's paperwork by voice, in Hindi, Hinglish or English.<br/>
  <b>Doodle</b> stays with each student and gives hints without giving away the answer.<br/>
  The teacher stays in charge: every change an agent wants to make is read back and confirmed first.
</p>

<p align="center">
  <i>Built for <b>Build 2036</b> (Hack2skill × TiE Indore), Theme 01: Applied AI &amp; Agentic Intelligence.</i>
</p>

---

## Links

| | |
|---|---|
| 🎬 Demo video | _added at submission_ |
| 📑 Solution deck | _added at submission_ |
| 📱 App (this repo) | Flutter web app for teachers and students |
| 🤖 AI service | [Tarklo/tarklo-ai-service](https://github.com/Tarklo/tarklo-ai-service): Python, FastAPI, Google ADK, Gemini Live |
| ⚙️ API server | `Tarklo/tarklo-server`: Go, Gin, PostgreSQL (private; access on request for judges) |

---

## The problem

A teacher in a regional coaching centre or school spends evenings on work that isn't teaching: setting papers from scratch, chasing students who haven't submitted, marking written answers, and guessing which part of the class is stuck. Their tools are in English, the menus take a dozen clicks per task, and none of the tools know their class.

Students have the opposite gap. When they're stuck at 10 pm there's nobody to ask, and the doubts they never ask never reach the teacher.

## What Tarklo does

Tarklo is one platform for both sides of a class: question banks, classes, assignments, marking, doubts and reports. Two AI agents work on top of the class's real data.

**Folio, the teacher's agent.** The teacher speaks, the way they would to an assistant:

> "Folio, kal 9B ke liye quadratic ka 10 question ka medium test bana do. Nahi, 8 questions, due Friday."
> _(Folio, make a 10-question medium quadratic test for 9B tomorrow. No, 8 questions, due Friday.)_

Folio searches the teacher's own question bank, builds the assignment, reads it back ("8 medium questions from Algebra, Class 9, due Friday. Release karun?"), and creates and releases it only after the teacher says yes. The teacher can interrupt at any point. Every step shows up in a live action log with its response time.

**Doodle, the student's study helper.** A student asks about a homework question, in text or with a photo of their working. Doodle gives one hint at a time. A second model checks each hint and rejects it if it gives the answer away. When a student is truly stuck, Doodle offers to send the doubt to the teacher's inbox, already summarised.

**Doubt grouping.** Open doubts are grouped into themes ("6 students stuck on forming the equation in Q3"). Folio can read those groups out, and the teacher can act on them right away, for example by asking for a practice set on that step.

---

## How Tarklo meets Theme 01

> _Develop autonomous multi-agent systems, vertical AI copilots, reasoning engines, and intelligent automation tools that transform decision-making across industries and public systems by 2036._

| What the theme asks for | How Tarklo does it, and where it lives |
|---|---|
| **Autonomous multi-agent systems** | Three agent systems built on Google ADK, each with its own job, handing work to one another:<br/>• **Folio supervisor**: one agent with 15 platform tools plus 10 specialist agents it calls as tools (variants, question splitter, marking, doubt reply, doubt grouping, report narrator, notes, mistakes, attendance) and a practice-set graph. AI service: `app/graphs/folio.py`.<br/>• **Practice-set workflow**: planner → retrieve questions → generator → verifier, looping back to fix errors at most a few times, then reviewer → assemble. `app/graphs/practice.py`.<br/>• **Doodle tutor workflow**: intake → context → tutor → guard, looping back if a hint leaks the answer, then escalation → finish. `app/graphs/doodle.py`.<br/>**Hand-offs**: Doodle escalates a doubt to the teacher's inbox, the doubt-grouping agent summarises it, and Folio reads it out and acts on the teacher's decision. |
| **Vertical AI copilot** | Folio is built for one job, running a classroom, and works on that classroom's own data. Its tools call the same authenticated REST API the app uses, as the logged-in teacher, so it can only see and change what that teacher can. It searches *this* teacher's bank, *this* class's roster and *this* student's report, rather than generating content from a blank page. |
| **Reasoning engine** | The agents reason over class data instead of chatting: the marking agent scores written answers against the key, the mistakes agent explains where marks were lost, the report narrator turns a report into a spoken summary, and doubt grouping clusters open doubts by underlying misconception. In the practice-set workflow, every new numeric answer is recomputed in Python from its formula and values, and a question that still doesn't check out is dropped before the reviewer sees it. |
| **Intelligent automation** | Tasks that take a dozen clicks become one sentence: create and release an assignment, remind everyone who hasn't submitted, take attendance from a spoken list of names, add a note to a student, generate fair question variants. |
| **Transforming decision-making** | The teacher's next lesson comes from evidence instead of guesswork: which students are stuck, on which step, and why. Doubts and results that already exist in the class feed that picture, so the teacher doesn't do extra data entry. |
| **…by 2036, in public systems** | See the [vision](#2036-vision): anonymised "where students get stuck" signals rolled up from class to institution to state, to inform curriculum decisions. |

### Safety: agents propose, the teacher decides

- **Every write is confirm-gated.** Creating or releasing an assignment, sending a reminder, saving attendance and writing a student note all return a spoken read-back first. The write runs only when a later call in the same chat repeats the *exact* same arguments with the teacher's confirmation. AI service: `app/tools/confirm.py`, `app/runtime/pending.py`.
- **Doodle never hands over the answer.** A separate guard model checks every hint, and only the final step of the workflow can speak to the student, so a hint that leaks the answer can't reach them.
- **Least privilege.** The AI service is never exposed to the browser. The Go server relays every request with a shared internal token, and the agent acts with the user's own token, so it has exactly that user's permissions.
- **Visible and auditable.** Each tool call appears in the action log with its latency (`lib/features/folio_voice/widgets/side_panel.dart`).

---

## Built for Bharat

- **Hindi, Hinglish and English**, spoken or typed. Agents answer in the user's language and script, and keep subject terms like "quadratic equation" in English, as Indian classrooms do.
- **Hindi request, English bank.** Folio keeps subject terms in English, so a request spoken in Hindi still searches the teacher's English question bank by its English keywords.
- **Voice first**, for teachers who are faster speaking than navigating menus, with barge-in so they can interrupt and correct mid-sentence.
- **Fair papers at coaching-centre scale.** Questions are stored as templates, and variants change the wording or the actual numbers, so the same syllabus gets a fresh, fair paper every batch and copying a neighbour stops working.
- **The app itself speaks four languages.** The sign-in screen and the landing page are in English, हिन्दी, मराठी and தமிழ், switchable from the globe menu (slang, split by page: [lib/i18n](lib/i18n/README.md)). The translations are not yet reviewed by native speakers.

---

## Architecture

```mermaid
flowchart TB
  subgraph Client["Flutter web app (this repo)"]
    T["Teacher: Folio chat + Folio voice"]
    S["Student: homework + Doodle"]
  end

  subgraph Server["tarklo-server (Go, Gin)"]
    API["REST API /api/v1<br/>OpenAPI 3, JWT, Google sign-in"]
    RELAY["SSE + WebSocket relay"]
  end

  subgraph AI["tarklo-ai-service (Python, FastAPI, Google ADK)"]
    FOLIO["Folio supervisor<br/>+ 10 specialist agents"]
    PRACTICE["Practice-set workflow"]
    DOODLE["Doodle workflow + answer-leak guard"]
    LIVE["Gemini Live session"]
  end

  DB[("PostgreSQL")]
  GEM["Gemini<br/>(Live: native audio + function calling)"]

  T -- "REST, SSE, WebSocket<br/>PCM 16 kHz in / 24 kHz out" --> Server
  S -- "REST, SSE" --> Server
  API --> DB
  RELAY -- "internal token + user token" --> AI
  LIVE <--> GEM
  FOLIO <--> GEM
  FOLIO -- "tool calls as the logged-in teacher" --> API
  DOODLE -- "question context" --> API
```

**Streaming end to end.** Folio and Doodle replies stream as Server-Sent Events from the AI service, through the Go server, to the app. The event types are `token`, `step`, `card`, `needs_confirmation`, `escalation`, `done` and `error`. Voice runs over a WebSocket carrying 16-bit PCM audio both ways plus JSON frames for transcripts, steps, cards, confirmations and interruptions. The contract is in the AI service's `docs/streaming.md`.

### Tech stack

| Layer | Technology |
|---|---|
| App | Flutter (web, mobile-first), `go_router`, Cubit (`flutter_bloc`), Dio, Web Audio for mic capture and playback |
| API server | Go, Gin, GORM, OpenAPI 3 with `oapi-codegen`, JWT and Google sign-in, Asynq on Redis for background jobs |
| AI service | Python 3.13, FastAPI, Google ADK 2 (agents and graph workflows), Pydantic |
| Models | Gemini Live for voice (native audio, function calling, transcription) on AI Studio or Vertex AI. Text agents default to Gemini; the provider can be switched per agent. |
| Data | PostgreSQL |
| Notifications | Go worker on Asynq sending email through Brevo |

---

## What's in this prototype

**Working now**
- Teacher platform: home, question banks (multiple choice, multi-select, numerical, written, fill-in-the-blank, matching, ordering, question groups), classes, assignments with auto-marking for objective answers, papers with PDF export, reports, doubts inbox, notifications.
- Student side: classes, today, homework, hand-ins, progress, doubts, Doodle.
- **Folio by text** (streamed) and **by voice** (Gemini Live), with read-back confirmation, live transcript, action log and latency display (last turn, median, p90).
- Doodle with the answer-leak guard and escalation to the teacher.
- Ten specialist agents and the practice-set workflow.

**New for Build 2036.** Tarklo's question-bank and classroom platform existed before the hackathon. The agent layer was built during it: the multi-agent AI service, Folio by text and by voice, the confirm gate, Doodle's workflow and guard, doubt grouping, and end-to-end streaming.

**Next**
- More of the teacher's day by voice: recording marks, scheduling sessions.
- Doodle by voice for students.
- Pilots with coaching centres.

### 2036 vision

- **Every classroom** gets an assistant that speaks the teacher's language and a companion for every student, priced for a coaching centre rather than a private school.
- **Analytics without data entry.** The picture of who is stuck builds itself from work the class already does.
- **Public systems.** Anonymised "where students get stuck" signals, rolled up from class to institution to state, inform curriculum and teacher-training decisions.

---

## Running it

The app needs `tarklo-server` running at `http://localhost:8080`. For Folio and Doodle, the server also needs `tarklo-ai-service` at `http://localhost:8090` (see that repo's README; `make dev-offline` runs it with scripted fake models and no API keys).

```bash
flutter pub get
cp .env.example .env            # set GOOGLE_WEB_CLIENT_ID for Google sign-in
make run                        # Chrome on http://localhost:3000
```

`make run` pins the web port to 3000. Flutter otherwise picks a new port on every launch, and Google
sign-in only works from origins listed on the OAuth client. Use `make run PORT=5001` to change it,
and `make run API_BASE_URL=https://host/api/v1` to point at a deployed server.

Build for the web:

```bash
make build
```

`GOOGLE_WEB_CLIENT_ID` must also appear in the server's `GOOGLE_CLIENT_IDS`. Create a Web OAuth client in Google Cloud Console and add your app's origin (locally, `http://localhost:<port>`) under Authorized JavaScript origins.

Checks:

```bash
flutter analyze
flutter test
```

### Project layout

```
lib/
  features/        one folder per screen area
    folio/          Folio text chat (streamed replies, result cards)
    folio_voice/    Folio by voice: live session, PCM audio, read-back card, action log, latency
    student/       student side, including doodle/
    banks/ classes/ assignments/ papers/ reports/ doubts/ home/ ...
  api/             typed clients for the server's REST API
  ui/              Tarklo design system components
  router/          go_router routes
assets/brand/      logo and the Folio and Doodle mascots
```

`PRODUCT.md` describes the product in full.

---

## License

See [LICENSE](LICENSE).
