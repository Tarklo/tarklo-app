# LumenSlate

> *AI-powered Teaching Assistant for Educators*  
> Lighten Teachers’ Loads with Smart, Agent-Driven Workflows — Because Teaching Is More Than
> Paperwork.

---

## 🔗 Repository & Demo Links

> ⚠️ **Note:** This repository **only contains the Flutter frontend code**.  
> The backend and AI microservice code are hosted in separate repositories. Links to all those
> repositories and the live MVP are provided below.

| Link Type                 | URL                                                                            |
|---------------------------|--------------------------------------------------------------------------------|
| 🧩 Frontend (Flutter Web) | [GitHub](https://github.com/Lumen-Slate/lumenslate.alpha.flutter.app)          |
| ⚙️ Backend (Go + MongoDB) | [GitHub](https://github.com/Lumen-Slate/lumenslate.alpha.gin.server)           |
| 🤖 AI Microservice (gRPC) | [GitHub](https://github.com/Lumen-Slate/lumenslate.alpha.gRPC.microservice.ai) |
| 📹 Demo Video (3 min)     | [Watch on Vimeo](https://vimeo.com/1094177673/9b0442be5d)                      |
| 🌐 Live MVP               | [Visit](http://34.9.202.17/teacher-dashboard)                                   |

---

## 🧾 About the Project

**LumenSlate** is an AI-first assistant for classrooms and coaching centres.  
It evaluates MCQ, MSQ, NAT, and Subjective answers, and generates constructive feedback—completely
automated.

- ✅ Teachers save hours
- ✅ Students get individual attention
- ✅ Plagiarism is reduced
- ✅ Learning is gamified and personalised

---

## 🖼️ MVP Snapshots

### Dashboard

<img src="assets/dashboard.png" width="500px" />

### Questions Page

<img src="assets/questions.png" width="500px" />

### Questions Bank Page

<img src="assets/questions-bank.png" width="500px" />

---

## 🧩 Architecture Overview

### ⚙️ System Architecture

<img src="assets/architecture.png" width="600px" />

---

### 🤖 Solo Agents – Powered by Google ADK

<img src="assets/solo-agents.png" width="600px" />

---

### 🧠 Orchestrated Agents – Powered by Google ADK

<img src="assets/Orchestrated-agents.png" width="600px" />

---

## 🚀 Getting Started

```bash
# Install Flutter
https://flutter.dev/docs/get-started/install

# Install dependencies
flutter pub get

# Copy env example and set your Google Web OAuth client ID
cp .env.example .env

# Run the app locally (pass Google client IDs as dart-defines)
flutter run -d chrome --dart-define-from-file=.env

# Build for production
flutter build web --dart-define-from-file=.env
```

`GOOGLE_WEB_CLIENT_ID` must match a client ID in the gin server `GOOGLE_CLIENT_IDS` list. Create a Web OAuth client in Google Cloud Console, then add your Flutter origin (for local: `http://localhost:<port>`) under Authorized JavaScript origins. Android also needs an Android OAuth client (package name + SHA-1), but still uses the **Web** client ID as `serverClientId`.


---

## 📁 Project Structure

```
lib/         → Dart source code  
web/         → Web entrypoint and static assets  
assets/      → Local images and resources  
firebase/    → Firebase-related configuration  
```

---

## 🌟 Features

### 👩‍🏫 For Teachers

* 💡 AI-generated context for stale questions
* 🔁 Unique variants for each student
* ✍️ Prompt-based assignment generation
* 📝 Auto-grading with personalised feedback
* ✂️ Smart segmentation for long questions

### 👨‍🎓 For Students (Planned Phase)

* 🎤 Voice / 🧾 Text / 📎 Doc submission
* 📈 AI-generated progress reports
* 🕹️ Gamified learning and interaction

---

## 🧠 Tech Stack

| Layer               | Tech Stack                                                               |
|---------------------|--------------------------------------------------------------------------|
| **Frontend**        | Flutter Web                                                              |
| **Backend**         | Go (Gin), Firebase                                                       |
| **AI Microservice** | gRPC, Vertex AI, Gemini                                                  |
| **Database**        | MongoDB                                                                  |
| **Infra**           | Google Cloud Run (backend & microservice)<br>Firebase Hosting (frontend) |
| **Other APIs**      | Google Speech-to-Text, Vertex AI RAG                                     |

---
