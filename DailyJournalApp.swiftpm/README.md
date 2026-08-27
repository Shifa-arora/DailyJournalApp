# Daily Journal App

**Daily Journal App** is a SwiftUI-based iOS application that allows users to:

* Record their daily thoughts and moods
* Ask questions about their day and get smart solutions
* Save entries and feedback **per user**
* Switch between **Light Mode** and **Dark Mode**
* Enjoy an attractive, emoji-enhanced interface

---

## Features

### User Login

* Users log in using their **name**.
* Each user’s journal entries and feedback are saved separately.

### Home Page

* Option to **Write** a journal entry or **Ask a Question**.
* **Write** section: Users can write their daily thoughts with emojis.
* **Ask** section: Users type a problem and get smart advice automatically.
* Background changes based on **Light / Dark Mode**:

  * Light Mode → Off White
  * Dark Mode → Soft Light Brown

### Smart AI Advice

* Recognizes keywords like: stress, sad, angry, tired, overthinking.
* Provides tailored suggestions and motivational tips.
* Answer updates **live** as user edits the question.

### Profile Page

* Displays username and avatar icon.
* Toggle **Dark Mode** on/off.
* Logout option.

### Feedback Page

* Users can submit feedback.
* Feedback is stored per user.
* Displays all previous feedbacks.

### Attractive UI

* Emojis in entries and questions.
* Gradient buttons and colored solution cards.
* Scrollable content for smooth user experience.

---

## Data Storage

* Uses **UserDefaults** to save:

  * Journal entries per user (`journalEntries_<username>`)
  * Feedback per user (`feedback_<username>`)
* Ensures that multiple users’ data do **not mix**.

---

## Project Structure

```
DailyJournalApp/
│
├─ DailyJournalAppApp.swift      # App entry point
├─ RootView.swift                # Decides login or main content
├─ LoginView.swift               # Login screen
├─ ContentView.swift             # Tab view for Home/Profile/Feedback
├─ HomeView.swift                # Main journal and question interface
├─ ProfileView.swift             # Profile page
├─ FeedbackView.swift            # Feedback page
├─ JournalEntry.swift            # Data model for journal entry
├─ Theme.swift                   # Color theme for light/dark modes
└─ Assets.xcassets               # App icons and images
```

---

## Theme & UI

* **Light Mode**: Off White background
* **Dark Mode**: Light Brown background
* Gradient buttons for actions
* Card-style entries and solutions
* Emoji-enhanced text to make the app lively

---

## How to Run

1. Open the project in **Xcode 15+**
2. Select **iOS Simulator** or a real device
3. Press **Run** (⌘R)

---

## Notes

* Designed for iOS 16 and above.
* Supports multiple users.
* Fully offline. All data is stored on device.

---

## License

This project is open source and free to use.
