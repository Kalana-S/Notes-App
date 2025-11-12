# 📝 Notes App (Flutter)

Notes-App-Flutter is a simple and elegant cross-platform application built using **Flutter**.  
It allows users to create, view, update, and delete personal notes — all stored locally using **SQLite (sqflite)**.  
The app also supports **Light** and **Dark** themes for an enhanced user experience.

---

## 🚀 Features

- **Create, Read, Update, and Delete (CRUD) Notes**
  - Add new notes with titles and content.
  - Edit existing notes.
  - Delete unwanted notes instantly.

- **Local Database (Offline Support)**
  - Uses **sqflite** for local data storage.
  - Works fully **offline**, no internet required.

- **Beautiful UI/UX**
  - Simple, responsive, and intuitive Material Design interface.
  - Smooth navigation between screens.

- **Dark & Light Themes**
  - Toggle between dark and light themes for comfortable use anytime.

---

## 📱 Screens

| Screen | Description |
|:------:|:-------------|
| 🏠 **Home Screen** | Displays a list of saved notes with title and creation time. |
| ➕ **Add Note Screen** | Create a new note with title and content. |
| 📝 **Update Note Screen** | Edit an existing note’s title or content. |
| 📖 **Note Detail Screen** | View full details of a selected note. |

---

## 🛠️ Technologies Used

### **Frontend & Backend**
- **Flutter (Dart)** – Cross-platform framework for UI and logic
- **sqflite** – SQLite plugin for local database storage
- **path** – For database file management
- **sqflite_common_ffi** – For running database on desktop platforms (Windows, macOS, Linux)

### **Development Tools**
- **Visual Studio Code** / **Android Studio**
- **Flutter SDK**

---

## 📦 Installation & Setup

1. **Clone this repository:**
   ```bash
   git clone https://github.com/Kalana-S/Notes-App-Flutter.git
   cd Notes-App-Flutter

2. **Get all dependencies:**
   ```bash
   flutter pub get

3. **Run the app:**
   ```bash
   flutter run

4. **(Optional) Build a release APK:**
   ```bash
   flutter build apk --release

---

## 💡 Usage

1. Tap the **Add (+)** button to create a new note.
2. Enter your note title and content, then save.
3. Tap on a note card to view full details.
4. Use the **Edit** (✏️) and **Delete** (🗑️) buttons to manage notes.
5. Switch between **Light** and **Dark** modes from the app theme settings.

---

## 🧠 Future Improvements

- Add search functionality.
- Add note categories or tags.
- Add cloud sync (Firebase / Supabase).
- Add reminders and notifications.

---

## 🤝 Contribution

Contributions are welcome! If you'd like to improve the project, feel free to fork the repository and submit a pull request.

---

## 📜 License

This project is open-source and available under the **MIT License**.

---

💡 *Developed with passion using Flutter, Dart!*

