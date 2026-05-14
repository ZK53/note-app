# 📝 Note App — Flutter + PHP REST API

A full-stack note-taking mobile application built using Flutter, PHP REST API, and MySQL.

The application allows users to create accounts, log in securely, and manage personal notes with full CRUD functionality.

---

## ✨ Features

- User Authentication (Sign Up / Login)
- Persistent Login using SharedPreferences
- Create Notes
- Edit Notes
- Delete Notes
- View User Notes
- Form Validation
- Loading States & Error Handling
- REST API Integration with PHP & MySQL
- Clean and Responsive UI

---

## 🛠️ Technologies Used

### Frontend
- Flutter
- Dart

### Backend
- PHP REST API
- MySQL

### Local Storage
- SharedPreferences

### Packages
- http
- shared_preferences

---

## 📂 Project Structure

```bash
lib/
├── api/
├── models/
├── pages/
├── utilities/
├── widgets/
└── main.dart
```

---

## 📸 Screenshots

### Login Page
![Login](screenshots/login.png)

### Sign Up Page
![Signup](screenshots/signup.png)

### Home Page
![Home](screenshots/home_page.png)

### Add Note
![Add Note](screenshots/add_note.png)

### Edit Note
![Edit Note](screenshots/edit_note.png)

---

## 🚀 Getting Started

### Clone the repository

```bash
git clone https://github.com/ZK53/note-app.git
```

### Install dependencies

```bash
flutter pub get
```

### Run the application

```bash
flutter run
```

---

## ⚙️ API Configuration

Update the backend server URL inside:

```dart
constants.dart
```

### Android Emulator

```dart
const String serverLink = "http://10.0.2.2:3000";
```

### Physical Device

```dart
const String serverLink = "http://YOUR_PC_IP:3000";
```

---

## 👨‍💻 Author

Mohamed Zakaria

- GitHub: https://github.com/ZK53
