# Flutter picks a random web port on every launch, which breaks Google sign-in (the origin
# must be authorised in Google Cloud). Add http://localhost:3000 to the OAuth client's authorised JavaScript origins.
PORT ?= 3000

.PHONY: run build i18n i18n-missing i18n-scan

# Run against the local server (http://localhost:8080). Override: make run API_BASE_URL=https://...
run:
	flutter run -d chrome --web-port $(PORT) --dart-define-from-file=.env $(if $(API_BASE_URL),--dart-define=API_BASE_URL=$(API_BASE_URL))

build:
	flutter build web --release --dart-define-from-file=.env

# Translations live in lib/i18n/<language>/<page>/<topic>.json. After editing them, regenerate
# lib/i18n/strings*.g.dart (committed) with this.
i18n:
	@# The lock keeps two runs (two people, two agents) from writing the generated files at once.
	flock /tmp/tarklo-slang.lock dart run slang

# Lists the lines English has that a language does not (those show English until translated).
i18n-missing:
	dart run slang analyze
	@cat lib/i18n/_missing_translations.json

# Lists text in the code that looks like words a person reads and is not translated yet:
#   make i18n-scan paths="lib/features/banks lib/features/home"
i18n-scan:
	python3 tool/i18n_scan.py $(paths)
