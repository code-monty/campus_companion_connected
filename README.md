# Campus Companion: Connected Campus Hub

**Course:** DCIT 26 - Application Development and Emerging Technologies   
**Assessment:** Finals Practical Laboratory Examination (Laboratory Activities 5–8)  
**Group Name:** `Code2Care`  
**GitHub Repository:** `<INSERT_GITHUB_REPOSITORY_URL>`

---

## Overview

**Campus Companion: Connected Campus Hub** is a Flutter application built from scratch for the DCIT 26 Finals Practical Laboratory Examination. It expands the Campus Companion theme with multi-screen navigation, structured campus resource data passing, live web API integration, and Git/GitHub version control:

- **Navigation (Lab 5):**
  - Distinct **Home**, **Profile**, and **About** screens.
  - Navigation `Drawer` (`lib/widgets/app_drawer.dart`) with working entries for **Home** and **About**.
  - Stack-style navigation (`Navigator.push` / `Navigator.pop`) from **Home** to **Profile**.
- **Campus Resources List & Details (Lab 6):**
  - Scrollable list of 5 structured `CampusResource` items (`RES-101` to `RES-105`) on **Home**.
  - Selecting a resource passes its `CampusResource` data to `ResourceDetailScreen` and displays its resource ID, title, description, rating, location, and operating hours.
- **Community Profile from Web API (Lab 7):**
  - Asynchronous `http.get` request (`async`/`await`) to `https://randomuser.me/api` via `CommunityProfileService`.
  - Displays profile image and full name with a **Refresh** action.
  - Tapping the profile card/image opens `CommunityProfileDetailScreen` showing `email`, `phone`, `city/country`, `username`, and `UUID`.
  - **Security:** `password`, `salt`, and hash (`md5`, `sha1`, `sha256`) fields are never stored or displayed.
  - Handles loading states, non-200 HTTP responses, empty/invalid JSON, and network/timeout errors with readable messages and a **Retry** button.

---

## Setup and Run Instructions

### Prerequisites
- Flutter SDK (`>= 3.x`, Dart SDK `^3.14.0`)
- Android Studio or VS Code with Flutter & Dart extensions
- An Android emulator or physical Android device (with USB debugging enabled)

### Steps to Run
1. **Clone the repository** (or extract the project folder):
   ```bash
   git clone <INSERT_GITHUB_REPOSITORY_URL>
   cd campus_companion_connected
   ```
2. **Install dependencies:**
   ```bash
   flutter pub get
   ```
3. **Verify static analysis and tests:**
   ```bash
   flutter analyze
   flutter test
   ```
4. **Run the app on an emulator or connected Android device:**
   ```bash
   flutter run
   ```

---

## Group Roster and Member Contribution Map

> **Note:** Replace the placeholder names and student numbers below with your actual group members before submission.

| No. | Member Name | Student Number | Assigned Feature / File Handled |
| --- | --- | --- | --- |
| 1 | `<Member 1 Name>` | `<Student No.>` | App entry point & theme (`lib/main.dart`), Navigation Drawer (`lib/widgets/app_drawer.dart`), Profile & About screens (`lib/screens/profile_screen.dart`, `lib/screens/about_screen.dart`), GitHub repo setup & `README.md` |
| 2 | `<Member 2 Name>` | `<Student No.>` | Home Screen (`lib/screens/home_screen.dart`), Campus Resource model (`lib/models/campus_resource.dart`), Resource Detail screen (`lib/screens/resource_detail_screen.dart`) |
| 3 | `<Member 3 Name>` | `<Student No.>` | Community Profile API model & service (`lib/models/community_profile.dart`, `lib/services/community_profile_service.dart`), Community Profile Detail screen (`lib/screens/community_profile_detail_screen.dart`), Android Internet permission (`android/app/src/main/AndroidManifest.xml`), tests (`test/widget_test.dart`), & `evidence/` |

---

## Project Structure

```text
lib/
├── main.dart
├── models/
│   ├── campus_resource.dart
│   └── community_profile.dart
├── screens/
│   ├── about_screen.dart
│   ├── community_profile_detail_screen.dart
│   ├── home_screen.dart
│   ├── profile_screen.dart
│   └── resource_detail_screen.dart
├── services/
│   └── community_profile_service.dart
└── widgets/
    └── app_drawer.dart
test/
└── widget_test.dart
```
