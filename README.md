# 🔥 Maharashtra Fire Safety Awareness Chatbot

A **WhatsApp-style chatbot** that provides information and awareness about the **Maharashtra Fire Prevention and Life Safety Measures (Amendment) Rules, 2025**, notified on 12th June 2025.

---

## 📋 Features

- **Interactive Chat Interface** — WhatsApp-like UI with full-screen responsive design
- **90+ Q&A Pairs** — Covers all aspects of the 2025 amendment
- **Two-Level Menu Navigation** — Categories → Questions → Answers
- **Smart Search** — Keyword-based search with multi-level matching
- **Right-Click Edit/Delete** — Edit or delete sent messages (desktop)
- **Long-Press Edit/Delete** — Same functionality on mobile
- **User Login System** — Simple login with name, phone, and password
- **Login History** — View all user logins with timestamps
- **Session Management** — Remembers user's position in menus
- **Related Questions** — Suggests related topics after each answer
- **Category Name Matching** — Type category names directly (e.g., "SOPs", "New Rules")

---

## 🗂️ Project Structure

fire-safety-chatbot/
├── index.html # Main chatbot interface
├── login.html # Login page
├── login.php # Saves login history to database
├── chat.php # Backend API - processes messages
├── get_history.php # Fetches login history
├── db.php # Database connection (NOT uploaded - sensitive)
├── db.example.php # Database connection template
├── chatbot.sql # Database schema + 90 Q&A pairs
├── .gitignore # Protects sensitive files
└── README.md # Project documentation


---

## 🗄️ Database

### Tables:
- **faq** — 90 question-answer pairs across 9 categories
- **chat_history** — Logs user conversations
- **intents** — Keyword-to-category mappings
- **user_sessions** — Tracks user menu state
- **related_questions** — Links related Q&A pairs
- **login_history** — Records user logins

### Categories:
| # | Category | Questions |
|---|----------|-----------|
| 1 | Amendment | 5 |
| 2 | New Rules | 11 |
| 3 | Compliance | 9 |
| 4 | ACMS & IoT | 14 |
| 5 | Responsibilities | 7 |
| 6 | Inspector/Auditor | 10 |
| 7 | SOPs | 8 |
| 8 | Citizen Awareness | 6 |
| 9 | Department Info | 6 |
| 10 | FAQ | 10 |

---

🛠️ Built With
Frontend: HTML5, CSS3, JavaScript (Vanilla)
Backend: PHP 8.2
Database: MySQL 8.0
Icons: Emoji

👨‍💻 Author
GitHub: https://github.com/snowstorm-ronin

📄 License
This project is for educational/demonstration purposes.
