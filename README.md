# College Student Registration System

## 1. Project Description

The College Student Registration System is a Flutter-based mobile application designed to collect and manage student registration details.

This application allows students to enter their personal information, academic details, contact information, and address. Registered student details are displayed in the application.

## 2. Technologies Used

- **Frontend:** Flutter
- **Programming Language:** Dart
- **IDE:** Android Studio / Visual Studio Code
- **Platform:** Android / iOS / Windows

## 3. Features

- Student registration form
- Student name and register number
- Date of birth
- Gender selection
- Department selection
- Year of study selection
- Email address
- Mobile number
- Residential address
- Form validation
- Register button
- Reset button
- Display registered student details
- Delete registered student details

## 4. Project Structure

```text
student_registration/
│
├── android/
├── ios/
├── lib/
│   └── main.dart
│
├── test/
├── web/
├── windows/
├── pubspec.yaml
└── README.md
```

## 5. Requirements

Install the following software before running the project:

1. Flutter SDK
2. Dart SDK
3. Android Studio or Visual Studio Code
4. Android Emulator or Physical Android Device

## 6. Installation Steps

### Step 1: Create Flutter Project

```bash
flutter create student_registration
```

### Step 2: Open Project

```bash
cd student_registration
```

### Step 3: Open the Project

Open the project using Android Studio or Visual Studio Code.

### Step 4: Add Source Code

Open the following file:

```text
lib/main.dart
```

Replace the existing code with the Student Registration Form Flutter code.

### Step 5: Install Dependencies

```bash
flutter pub get
```

### Step 6: Run Application

```bash
flutter run
```

## 7. Application Workflow

1. Launch the Student Registration Application.
2. Enter the student's name.
3. Enter the register number.
4. Enter the date of birth.
5. Select gender.
6. Select department.
7. Select year of study.
8. Enter email address.
9. Enter mobile number.
10. Enter residential address.
11. Click the Register button.
12. The registered student details will appear below the form.

## 8. Sample Student Details

| Field | Sample Value |
|---|---|
| Student Name | Arun Kumar |
| Register Number | 101 |
| Date of Birth | 15/05/2005 |
| Gender | Male |
| Department | Computer Science |
| Year | First Year |
| Email | arun@gmail.com |
| Mobile | 9876543210 |
| Address | Salem, Tamil Nadu |

## 9. Data Storage

The current application uses an in-memory Dart list to store student details.

**Important:** Student information is temporary. Data will be lost when the application is closed or restarted.

For permanent storage, Firebase or SQLite can be integrated.

## 10. Future Enhancements

- Firebase database integration
- Admin login
- Student login
- Search student details
- Update student information
- Permanent student data storage
- Export student records to Excel
- Generate student ID cards
- Attendance management
- Multiple computer access

## 11. Advantages

- Simple and user-friendly interface.
- Easy student registration.
- Reduces manual registration work.
- Displays registered student details.
- Supports multiple departments.
- Easy to extend with database functionality.

## 12. Conclusion

The College Student Registration System provides a simple and efficient way to collect and display student registration information using Flutter.

This project can be further developed into a complete College Management System by integrating Firebase, authentication, and other student management features.

---

**Project Name:** College Student Registration System  
**Developed Using:** Flutter and Dart  
**Application Type:** Student Management Application
