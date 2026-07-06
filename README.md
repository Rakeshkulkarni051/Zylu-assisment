# Zylu HR — Employee Management Application.

A Flutter application built as part of the Flutter Developer coding assignment for Zylu. The application displays employee records fetched from a cloud database and flags employees who have completed 5 or more years of service and are currently active.

---

## Table of Contents

1. [Assignment Requirements](#assignment-requirements)
2. [Tech Stack](#tech-stack)
3. [Architecture](#architecture)
4. [Folder Structure](#folder-structure)
5. [Application Flow](#application-flow)
6. [Database Design](#database-design)
7. [Business Logic — Green Flag Criteria](#business-logic--green-flag-criteria)
8. [Setup Instructions](#setup-instructions)
9. [Screenshots](#screenshots)
10. [Backend Choice — Rationale](#backend-choice--rationale)
11. [Future Enhancements](#future-enhancements)
12. [Author](#author)

---

## Assignment Requirements

The assignment specified the following requirements:

- Develop a Flutter application that displays all employees.
- Any employee who has been with the organization for more than 5 years **and** is currently active must be flagged in green.
- Backend and database of choice are allowed. A PHP Laravel backend was mentioned as a plus, not a mandatory requirement.
- Submission within 48 hours.

This document covers the complete implementation, architectural decisions, and reasoning behind the technology choices made.

---

## Tech Stack

| Layer | Technology |
|---|---|
| Frontend Framework | Flutter (Dart) |
| State Management | Provider |
| Backend / Database | Firebase Firestore (NoSQL, cloud-hosted) |
| Architecture Pattern | MVVM + Repository Pattern |
| Platform Targets | Android, iOS, Web |

---

## Architecture

The application follows the **MVVM (Model-View-ViewModel)** pattern combined with a **Repository Pattern**, which separates data access from business logic and keeps the UI layer free of direct database calls.

```
View (UI)
   |
   v
ViewModel (State + Business Logic)
   |
   v
Repository (Abstraction Layer)
   |
   v
Service (Firestore Communication)
   |
   v
Firestore (Database)
```

**Why this structure was chosen:**

- **Separation of Concerns** — UI widgets never talk to Firestore directly. Every layer has exactly one responsibility.
- **Testability** — Business logic in the ViewModel can be unit tested independently of Firebase or UI.
- **Scalability** — If the backend changes in the future (for example, to a Laravel REST API), only the Service layer needs to change. The Repository, ViewModel, and UI remain untouched.
- **SOLID Compliance** — The Repository abstracts the data source (Dependency Inversion), each class has a single responsibility, and the structure is open for extension without modifying existing code.

---

## Folder Structure

```
lib/
├── main.dart                          Application entry point, Firebase init, Provider setup
│
├── core/
│   ├── app_constants.dart             Colors, spacing, durations, static config
│   ├── app_theme.dart                 Centralized Material theme
│   └── date_utils.dart                Date calculations and green-flag eligibility logic
│
├── models/
│   └── employee.dart                  Employee data model (fromMap / toMap serialization)
│
├── services/
│   └── firestore_service.dart         Direct Firestore read/write operations
│
├── repositories/
│   └── employee_repository.dart       Abstraction between Service and ViewModel
│
├── viewmodels/
│   └── employee_viewmodel.dart        State management, exposes data and actions to UI
│
├── views/
│   ├── splash_screen.dart             Animated splash screen
│   ├── employee_screen.dart           Main employee listing screen
│   └── add_employee_screen.dart       Form to add a new employee
│
└── widgets/
    ├── employee_card.dart             Reusable employee card component
    └── green_badge.dart               Reusable eligibility badge component
```

Each layer is isolated into its own folder so that responsibilities are immediately clear to anyone reviewing the codebase.

---

## Application Flow

1. **Splash Screen** — Animated branded entry screen, then navigates to the employee listing.
2. **Employee Listing Screen** — Displays all employees as cards in real time, fetched via a Firestore stream. Employees meeting the 5+ years and active criteria are visually flagged in green.
3. **Add Employee Screen** — Accessible via the add button on the employee listing screen. Contains a validated form to add a new employee, writing directly to Firestore. On success, the user is returned to the employee listing screen, where the new record appears immediately due to the live stream connection.

---

## Database Design

**Database:** Firebase Firestore (NoSQL document-based database)

**Collection:** `employees`

| Field | Type | Description |
|---|---|---|
| name | string | Full name of the employee |
| designation | string | Job title |
| department | string | Department the employee belongs to |
| joiningDate | string (yyyy-MM-dd) | Date of joining the organization |
| isActive | boolean | Current employment status |
| email | string | Contact email |
| phone | string | Contact phone number |
| avatarColor | string (hex) | Color used for the employee's avatar initials |

Example document:

```json
{
  "name": "Rakesh Kulkarni",
  "designation": "Flutter Developer",
  "department": "Engineering",
  "joiningDate": "2018-06-15",
  "isActive": true,
  "email": "rakesh@zylu.com",
  "phone": "9876543210",
  "avatarColor": "#6C63FF"
}
```

Data is fetched using a Firestore snapshot stream, meaning the UI updates automatically whenever a record is added, edited, or removed, without requiring a manual refresh.

---

## Business Logic — Green Flag Criteria

The core requirement of the assignment is implemented in `core/date_utils.dart`.

**Rule:** An employee is flagged in green only if both conditions are true:

1. Years of service is 5 or more, calculated precisely from the joining date to the current date (accounting for whether the work anniversary has occurred yet in the current year).
2. The employee's `isActive` status is `true`.

```dart
static bool isEligibleForBadge(String joiningDate, bool isActive) {
  final years = calculateYearsWorked(joiningDate);
  return years >= 5 && isActive;
}
```

This logic is kept independent of the UI layer, so it can be reused or unit tested without involving widgets.

---

## Setup Instructions

**Prerequisites**

- Flutter SDK installed (3.x or above)
- A Firebase project with Firestore enabled
- Android Studio / VS Code with Flutter extension

**Steps**

```bash
# Clone the repository
git clone https://github.com/Rakeshkulkarni051/Zylu-assisment.git
cd Zylu-assisment

# Install dependencies
flutter pub get

# Run the application
flutter run
```

The application connects to Firestore using the configuration already included in the repository under `lib/firebase_options.dart`. No additional setup is required to view live employee data.

**To build a release APK:**

```bash
flutter build apk --release
```

The generated APK will be located at:
```
build/app/outputs/flutter-apk/app-release.apk
```

---

## Screenshots

![Zylu HR Screenshots](https://github.com/Rakeshkulkarni051/Zylu-assisment/blob/378e0784538dfa66f9c2054f410518d590c03dee/screenshots.jpeg)

---

## Backend Choice — Rationale

The assignment explicitly states that the backend and database are of the candidate's choice, with a PHP Laravel backend mentioned as a plus rather than a requirement. Firebase Firestore was selected for this submission for the following reasons:

- **Zero setup for the reviewer** — Firestore is cloud-hosted, so the application runs immediately after `flutter pub get` and `flutter run`, with no need to install XAMPP, configure PHP, set up Apache, or import SQL files.
- **Real-time data sync** — Firestore streams allow the UI to update instantly when data changes, which directly improved the demo experience for this assignment.
- **Time efficiency within the 48-hour window** — This allowed full focus to be placed on architecture, clean code, and UI quality, rather than spending time on backend server setup.

This decision was made with the understanding that in a production environment requiring relational data, complex joins, or SQL-based reporting, a PHP Laravel and MySQL backend would be a more suitable choice. The architecture was intentionally designed to allow backend replacement without affecting business logic or UI. The Repository Pattern used in this project ensures that this transition would require changes only in the Service layer, with no changes needed to the UI, ViewModel, or business logic.

---

## Future Enhancements

The following improvements would be the natural next steps if this application were to move toward production:

- **Migrate backend to PHP Laravel with MySQL**, exposing REST APIs for employee CRUD operations, while keeping the existing Repository Pattern intact so the Flutter codebase requires minimal change. This would also allow relational employee data (departments, roles, attendance, payroll) to be modeled properly using SQL joins, which Firestore is not well suited for.
- **Authentication and Role-Based Access Control**, so that only authorized HR personnel can add, edit, or remove employee records.
- **Pagination and lazy loading** for handling large employee datasets efficiently.
- **Search and filter functionality** across name, department, and designation.
- **Edit and delete employee operations** to complete full CRUD functionality.
- **Offline support and local caching** to allow the application to function without an active internet connection.
- **Unit and widget testing** across the ViewModel and business logic layers.
- **CI/CD pipeline** for automated builds and deployments.

---

## Author

**Rakesh Kulkarni**
Flutter Developer Candidate — Zylu

----

Thank you for reviewing this submission. I appreciate the opportunity to complete this assignment and look forward to discussing the implementation and architectural decisions during the technical interview.
