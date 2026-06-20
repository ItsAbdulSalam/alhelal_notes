# 📱 Alhelal Notes App

A professional, feature-rich notes management application built with **Flutter** and powered by **Supabase**. The app follows clean architecture principles and robust state management to deliver a seamless user experience.

---

## 🚀 Key Features

- **Secure Authentication:** User registration and login managed via Supabase Auth.
- **Full CRUD Operations:** Create, read, update, and delete notes in real-time.
- **Search Functionality:** Quickly find notes using an optimized search page.
- **Custom Themes:** Dynamic theme switching (Light/Dark mode) managed via state.
- **Splendid UI/UX:** Clean, intuitive interface based on professional Figma designs.

---

## 🛠️ Tech Stack & Architecture

### **Frontend**

- **Framework:** Flutter (Android & iOS)
- **Language:** Dart
- **State Management:** BLoC / Cubit (Separation of UI and Business Logic)
- **Dependency Injection:** Get_it / Injection Container

### **Backend & Services**

- **Cloud Infrastructure:** Supabase
- **Database:** PostgreSQL (Relational Database)
- **Authentication:** Supabase Auth Guard

### **Tools & Workflow**

- **IDE:** VS Code
- **API Testing:** Postman
- **Version Control:** Git & GitHub
- **Deployment:** Google Play Console (Closed Testing - Alpha)

---

## 📂 Project Structure (Clean Architecture)

The project is structured into features, strictly separating concerns:

```text
lib/
│
├── core/                  # Shared configurations, themes, and dependency injection
│   ├── di/
│   └── themes/
│
└── features/
    └── notes/             # Main application feature
        ├── data/          # Models, Repositories implementations, and Datasources
        ├── domain/        # Entities, Repository interfaces, and Use cases
        └── presentation/  # Cubits, Pages (UI), and Custom Widgets
```
