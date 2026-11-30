# Flutter picks a random web port on every launch, which breaks Google sign-in (the origin
# must be authorised in Google Cloud). Add http://localhost:3000 to the OAuth client's authorised JavaScript origins.
PORT ?= 3000

.PHONY: run build

# Run against the local server (http://localhost:8080). Override: make run API_BASE_URL=https://...
run:
	flutter run -d chrome --web-port $(PORT) --dart-define-from-file=.env $(if $(API_BASE_URL),--dart-define=API_BASE_URL=$(API_BASE_URL))

build:
	flutter build web --release --dart-define-from-file=.env
