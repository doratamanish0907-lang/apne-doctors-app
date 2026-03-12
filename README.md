# ApneDoctors Healthcare App

Flutter healthcare application for doctor discovery, appointment booking, and prescription preview.

---

## Features

### Authentication
- Login
- Signup

### Doctor Discovery
- Dataset powered doctor list
- Search by specialization
- Sort by rating and consultation fee

### Doctor Profile
- Doctor name
- Specialization
- Experience
- Rating
- Consultation fee
- Availability

### Appointment Booking
- Date picker
- Time slots
- Symptoms input
- Optional notes

### Symptom Checker (AI Recommendation)
Users input symptoms and receive recommended doctor specialization.

### Prescription Preview
Displays:
- Doctor
- Patient
- Symptoms
- Diagnosis
- Medicines
- Dosage

---

## Architecture

```
lib
 ├ features
 │   ├ authentication
 │   ├ doctor_discovery
 │   ├ appointments
 │   └ prescriptions
 ├ models
 ├ repositories
 ├ services
 └ ui
```

---

## Offline Support

Doctor data can be cached locally using Hive or SQLite to allow offline access.

---

## Security Design

- HTTPS API communication
- Secure token storage
- JWT authentication
- Session expiration

---

## Setup

```bash
flutter pub get
flutter run
```

---

## Screenshots

![Dashboard](screenshots/dashboard.png)
![Doctor List](screenshots/doctor_list.png)
![Doctor Profile](screenshots/doctor_profile.png)
![Appointment](screenshots/appointment.png)
![Symptom Checker](screenshots/symptom_checker.png)
