# Translations

The app speaks English, Hindi (`hi`), Marathi (`mr`) and Tamil (`ta`), using
[slang](https://pub.dev/packages/slang). Text is split by language, then by page, then by
topic, so a screen's words are in a few short files instead of one long one.

```
lib/i18n/
  en/                     English is the base language
    auth/                 the sign-in screen
      hero.json           the tagline and the Folio / Doodle captions
      form.json           headings, tabs, field labels, buttons
      errors.json         every error line
      legal.json          "By continuing you agree to…"
      verifyEmail.json    "Check your inbox"
      forgot.json         "Reset your password"
      toast.json
      a11y.json           labels for screen readers
    landing/              the public landing page
      nav.json  hero.json  marquee.json  ais.json  how.json
      features.json  students.json  closing.json  footer.json
  hi/  mr/  ta/           the same folders and files, translated
  strings*.g.dart         generated, committed. Don't edit.
  app_locale.dart         names, script fonts and helpers for each language
  app_language.dart       the picked language, remembered in the browser
```

A line is reached as `t.<page>.<topic>.<key>`, so `landing/hero.json` → `"lede"` is
`context.t.landing.hero.lede`. Lists are lists (`context.t.landing.hero.claims`).

## Use it

In a widget, read from `context.t`: it rebuilds when the language changes.

```dart
Text(context.t.landing.hero.lede)
Text(context.t.auth.verifyEmail.body(email: address))   // a line with a {email} value
```

Outside a widget, or for a language other than the current one, use `AppLocale.hi.strings`.
State that must survive a language change (an error, a toast) should hold a key, not the
text, and look the text up when it is drawn. `AuthMessage` does this for the sign-in screen.

A line with a value uses `{name}` in the JSON. To set the value in another style, split the
line around it with `around((v) => t.auth.verifyEmail.body(email: v))`.

## Add or change a line

1. Edit the JSON in `en/` (and the other languages if you can).
2. Run `make i18n` to regenerate `strings*.g.dart`.
3. Use it as `context.t.…`.

A language that lacks a line shows the English one, so a page can be translated bit by bit.
`make i18n-missing` lists what each language still lacks.

## Add a language

1. Copy `en/` to a new folder named with the language code (for example `bn/`) and translate it.
2. `make i18n`.
3. Add its names to `AppLocaleLook` in `app_locale.dart`. If its script needs a fallback font
   (the three Indic scripts do), add it to `script()` there too.
4. `make test`: the tests in `test/features/auth/sign_in_strings_test.dart` and
   `test/features/landing/landing_content_test.dart` check that every language covers the
   sign-in screen and the landing page.

## Translating a page (the rules every page follows)

**What is translated.** Everything a person reads: text, button and menu labels, hints and
placeholders, tooltips, `semanticLabel`s (screen readers), toasts and snackbars, dialogs, empty and
error states, the text on an enum (`QuestionType.label`), counts ("3 questions"), and phrases built
in code ("Due Thursday"). **What is not:** things that come from the server or the teacher (names,
class and bank titles, question text), the brand names Tarklo, Folio and Doodle, wire values, route
paths, keys, units and symbols (Ω, V, %), and log or error text no one sees.

**Where it goes.** One folder per page under each language, small files per topic:
`lib/i18n/<language>/<page>/<topic>.json`, reached as `t.<page>.<topic>.<key>`. A page nests when it
is big (`student/work/answers.json` is `t.student.work.answers`). Keep a topic file to about 40 lines
or fewer; group by the part of the screen (header, filters, empty states, editor, toasts). Keys are
camelCase, named for what the line says (`addQuestion`, `emptyTitle`), never for where it is.

**English stays exactly as it is now.** Do not reword. Existing tests find text by its English words,
and the product copy has been reviewed. Move the string, character for character.

**How the code changes.**
- In a widget: `context.t.<page>.<topic>.<key>` (import `package:tarklo/i18n/app_locale.dart`).
- Outside a widget (a cubit, a model, an enum getter): the top-level `t.<page>.<topic>.<key>`. It is
  read when the line is built; the app redraws everything when the language changes.
- Anything that was `const` and held text can no longer be `const`. Drop the `const`.
- A line with a value uses `{name}` in the JSON and is called with a named argument:
  `"dueOn": "Due {date}"` is `t.x.dueOn(date: d)`. Use the same `{names}` in every language.
- Counts use plural forms. `"questions": {"one": "{n} question", "other": "{n} questions"}` is
  `t.x.questions(n: 3)`. The parameter must be called `n`. Give both forms in every language.
- Lists stay lists (`"claims": ["a", "b"]` is `t.x.claims`).
- An enum with a `label` keeps `label` as a getter that reads the translation, so call sites don't
  change: `String get label => switch (this) { a => t.x.labels.a, ... }`.
- Dates and numbers drawn with `DateFormat` already follow the language; don't wrap them.
- Text that must stay English on purpose gets `// i18n-ignore` at the end of its line.

**Translating.** Write Hindi (`hi`), Marathi (`mr`) and Tamil (`ta`) as a teacher or student in India
would say it: plain, short, warm, no exclamation marks. Keep subject words (quadratic equation,
refraction), the brand names, and Latin product terms people say in English (Google, Gmail, PDF,
OTP, email) in Latin letters. Keep every `{placeholder}` exactly. Every language needs every line.

**Check your work** (run only for your own page, one Flutter command at a time):
1. `make i18n` regenerates the Dart (it takes a lock; wait if it is busy).
2. `python3 tool/i18n_scan.py <your folders>` should print `0 flagged`.
3. `dart format` only the files you edited (never the whole of `lib`: the project formats at
   180 columns and a whole-tree format rewraps files nobody touched).
4. `flutter analyze <your folders>` and `flutter test <your test folders>` are clean.
   `flutter test test/i18n` checks that every language has every line and every placeholder.

## Style

- No exclamation marks, in any language (a test checks).
- Keep subject words (quadratic equation, refraction) in English, as classrooms do.
- Keep the product names Tarklo, Folio and Doodle in Latin letters.

## Status

Written for the hackathon prototype and **not yet reviewed by native speakers**. Every screen in the
app is translated into Hindi, Marathi and Tamil, including the landing page's demo chats and
the sign-in and profile pages. What is deliberately left in English:

- The PDF exports (papers, reports): the PDF library's built-in fonts cannot draw Devanagari or
  Tamil. Spreadsheet exports are translated.
- What the server and people provide: names, class and bank titles, question text, what a student
  types, and what Folio and Doodle answer (they answer in the language of the person asking).
- Brand names (Tarklo, Folio, Doodle) and units and symbols.
- Text the app saves to the server as data (for example a paper's default section name).
