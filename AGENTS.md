# AGENTS.md: tarklo-app

Flutter web app for Tarklo, with a teacher side and a student side. It talks only to `tarklo-server`.
`PRODUCT.md` describes the product; `README.md` covers the architecture and setup.

## Commands

```bash
flutter pub get
make run            # Chrome on http://localhost:3000; the port matters for Google sign-in
flutter analyze
flutter test        # or one folder: flutter test test/features/reports
make i18n           # regenerate translations after editing lib/i18n/**/*.json
make i18n-scan paths="lib/features/reports"   # finds text that is not translated yet
```

## Where things go

- `lib/features/<screen>/`: one folder per screen area, with Cubits in `state/` and parts in `widgets/`.
  Student screens are in `lib/features/student/`.
- `lib/api/`: typed clients and models for the server. `lib/api/stream/` reads streamed replies.
- `lib/ui/`: the shared Tarklo components. Look here before writing a new widget.
- `lib/theme/tarklo_theme.dart`: colours, type and assets. `lib/router/router.dart`: all routes.
- `test/` mirrors `lib/`.

## Rules

- **Text goes in `lib/i18n/`, never inline.** Add the English line, add Hindi, Marathi and Tamil if you
  can, then run `make i18n` and commit the generated `strings*.g.dart`. See `lib/i18n/README.md`.
  The translations have not been checked by native speakers, so don't describe them as reviewed.
- **PDF exports stay in English** on purpose: the built-in PDF font can't draw Devanagari or Tamil.
- **Never fake AI output.** If the AI service can't answer, show `FolioNotConnected` or
  `DoodleNotConnected` from `lib/ui/tk_ai.dart`.
- **Design comes from `tarklo-design`.** Read its `AGENTS.md` before changing UI. Use
  `context.tk.<token>` for colours, never a hex value, so the Evening theme works.
- **One action colour per side:** cobalt for teachers, marigold for students. Shared and student widgets
  use `context.tk.action`, `actionInk` (text, icons, borders), `actionSoft` and `onAction`, not `cobalt`.
- **A score is never the action colour.** Score bars and rings are mint when good, marigold when middling
  and coral when weak: use `scoreColor` in `features/student/progress/progress_logic.dart`. Marigold there
  reads as a warning.
- **The AIs are Folio (teacher) and Doodle (student).** Folio's surfaces use the `folio` tokens, Doodle's
  the marigold ones; the AI spark is marigold for both. Mascot motion follows tarklo-design's
  `mascots/motion.html`: `lib/ui/tk_rig_motion.dart`.
- **The API contract belongs to `tarklo-server`** (`api/<domain>/`). Change it there first, then here.

## Project board

All Tarklo work, in every repo, is planned on one GitHub Project: [Tarklo](https://github.com/orgs/Tarklo/projects/1). The commands
and field IDs for updating it are in the board's README:

```bash
gh project view 1 --owner Tarklo --format json --jq .readme   # needs: gh auth refresh -s project
gh project item-list 1 --owner Tarklo --limit 200 --format json
```

- **Before starting work,** find its item on the board. If there is none, open an issue in the repo
  where the code changes, with a type (Feature, Bug or Task), and add it to the board. Skip this only
  for trivial edits such as a typo.
- **Keep Status true as you go:** Backlog → Ready → In progress → In review → Done. Move an item to
  In progress when you start it, and to In review when a PR is open or the commits are waiting to be
  pushed. Done means it is on `main`.
- **Link the code.** Commits use `Refs #12`; the PR, or the last commit, uses `Closes #12`. For another
  repo, write `Tarklo/tarklo-server#12`.
- **Found something else?** Put the bug or follow-up on the board in Backlog. Don't fix it quietly
  inside unrelated work, and don't only mention it in chat.
- **People decide priority.** Leave Priority empty on items you add unless you were told what it is.
- **Work across repos** gets one parent issue where the user sees the change, with a sub-issue in each
  other repo.
- **Some repos are public:** `tarklo-app`, `tarklo-ai-service` and `tarklo-email-assets`. Their issues
  are too. Security problems, customer details and unannounced plans go on the board as draft items
  (the board is private) or in a private repo.

## The other repos

| Repo | What it is |
|---|---|
| `tarklo-app` | Flutter web app for teachers and students |
| `tarklo-server` | Go API, background worker, PostgreSQL |
| `tarklo-ai-service` | Python service that runs the AI agents; only the server calls it |
| `tarklo-notification-service` | Go worker that sends email through Brevo |
| `tarklo-design` | Brand book, tokens, wireframes and email templates |
| `tarklo-email-assets` | Images used in emails |
| `tarklo-browser-extension` | Browser extension (early skeleton) |

They are normally checked out side by side in one folder.
