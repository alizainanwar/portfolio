# Ali Zain Anwar — Personal Portfolio App

A clean, single-page portfolio app for Ali Zain Anwar, Flutter Developer
based in Lahore, Punjab, Pakistan.

## Sections

- Hero — profile photo, name, headline, location, Email / LinkedIn / GitHub links
- About
- Skills
- Projects — with a filter (All / Client / University / Personal)
- Experience — Freelance Flutter Developer, Self-Employed, Jan 2025 – Present
- Education — BS Software Engineering, University of Gujrat (CGPA 3.09)
- Certifications
- Contact — phone, email, GitHub, LinkedIn

## Projects shown

1. Bakery Business Management App (UK client) — https://github.com/alizainanwar/bakery
2. Hostel Mess Management System (Final Year Project) — https://github.com/alizainanwar/mess_management_system
3. Income Tax Calculator
4. Expense Tracker App — https://github.com/alizainanwar/flutter-expense-tracker
5. Personal Portfolio App — https://portfolio-667c2.web.app

## Architecture

- All screens are `StatelessWidget` only — no `StatefulWidget`.
- State with **GetX**: `GetXController` + `Rx` values, `Obx` for UI updates,
  dependency injection with `Get.put` / `Get.find`.
- Reusable widgets live in `lib/widgets/` (`SectionTitle`, `SkillChip`,
  `ProjectCard`, `CustomButton`, `InfoRow`) and are used everywhere
  instead of duplicated UI code.
- Code is kept easy, clean and minimal. The app works offline — Firebase
  config files are kept in the repo but the portfolio does not initialise
  Firebase.
- Profile photo is `assets/images/profile.jpg`, shown in the Hero.

## Getting started

```bash
flutter pub get
flutter run
```

## Tech

- Flutter + Dart
- `get` (GetX) for state management

## Links

- GitHub: https://github.com/alizainanwar
- LinkedIn: https://www.linkedin.com/in/ali-zain-anwar-a47666346
- Email: zain715741@gmail.com
- Phone: 03451314782
