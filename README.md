# MedCare Hub - Senior Flutter Developer Assessment

## Overview

A single-page Medical Center Dashboard built for a Senior Flutter Developer assessment. Completely rebranded from "paxform_health" to "MedCare Hub" with modern UI components and clean architecture.

**Developer:** Emmanuel Aderemi  
**Branch:** [feature/medical-center-ui](https://github.com/Emmyu/flutter-assesment-paxform/tree/feature/medical-center-ui)  
**Status:** Ready for review

## Features

* Medical center dashboard with search functionality
* Doctor appointment cards with scheduling
* Quick action buttons for booking appointments
* Medical categories grid (General, Heart, Dentist, Skin, etc.)
* Nearby doctors list with ratings
* Horizontal scrolling medical centers
* Custom SVG icons integration

## Technical Stack

* **Flutter SDK:** 3.35.4+
* **Dependencies:** flutter_svg, cupertino_icons
* **Design:** Material 3, PublicSans font, #0A61B4 primary color
* **Architecture:** Clean component structure with reusable widgets

## Quick Start

```bash
git clone https://github.com/Emmyu/flutter-assesment-paxform.git
cd flutter-assesment-paxform
git checkout feature/medical-center-ui
flutter pub get
flutter run
```

## Project Structure

```
lib/
├── components/          # Reusable UI components
│   ├── appointment_options.dart
│   ├── doctor_carousel.dart
│   ├── medical_categories.dart
│   ├── nearby_centers.dart
│   ├── nearby_doctors.dart
│   └── search_field.dart
├── screens/
│   └── dashboard_screen.dart
└── main.dart
```

## Assessment Deliverables

* Clean, well-organized Flutter code with proper widget composition
* Working APK that compiles successfully
* Professional UI implementation following Material 3 design
* Custom SVG icon integration
* Meaningful git history with logical commits

## Requirements Met

* Pixel-perfect design implementation
* Static mock data (no API calls)
* Compiles to working APK
* Clean, readable code structure
* Proper widget composition

---

**Repository:** [Emmyu/flutter-assesment-paxform](https://github.com/Emmyu/flutter-assesment-paxform)  
**Branch:** [feature/medical-center-ui](https://github.com/Emmyu/flutter-assesment-paxform/tree/feature/medical-center-ui)