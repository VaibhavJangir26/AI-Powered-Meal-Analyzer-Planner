# AI Food Planner App

## Overview

**AI Food Planner** is a Flutter-based mobile application that enables users to upload images of food and receive detailed nutritional information, meal recommendations, and personalized meal plans tailored to specific health goals. The app also includes features like meal history tracking and profile management.

The app leverages AI-powered food recognition (via Gemini AI) and combines **Provider** for local state management with **BLoC** for handling API calls to provide a seamless user experience.

---

## Key Features

- **Image Upload & Food Recognition**  
  Upload multiple food images and get detailed nutritional info using AI-powered recognition with Gemini AI.

- **Personalized Meal Plans**  
  Customize meal plans based on your health goals such as weight loss, muscle gain, and disease prevention (e.g., cancer-fighting diets).

- **Meal History**  
  Track your previous meals with detailed nutritional data, with options to delete or clear your meal history.

- **Profile & Preferences**  
  Manage your user profile, set health goals, and adjust app settings for a personalized experience.

- **Responsive UI**  
  Clean, intuitive, and responsive interface designed for all device types.

- **State Management**  
  Uses **Provider** for local app state and **BLoC** for complex API interactions.

---

## Technologies Used

- **Flutter**  
- **Dart**  
- **Provider** (State management)  
- **BLoC** (API state management)  
- **Gemini AI** (Food recognition and nutritional analysis)  
- **Firebase** (Optional: authentication, cloud storage, syncing)  
- **sqflite** (Local storage before syncing to API/Barto)

---
Folder Structure
lib/
 ├── blocs/              # BLoC files for API interactions
 ├── models/             # Data models
 ├── providers/          # Providers for local state management
 ├── screens/            # UI Screens
 ├── services/           # API & Gemini AI service integration
 ├── utils/              # Utility functions and constants
 └── main.dart           # App entry point



## Installation

### 1. Clone the repository

```bash
git clone https://github.com/VaibhavJangir26/AI-Powered-Meal-Analyzer-Planner.git
cd AI-Powered-Meal-Analyzer-Planner
