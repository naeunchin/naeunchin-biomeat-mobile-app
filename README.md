# BiomEat

Welcome to BiomEat - a health and nutrition tracking app designed to feed your gut microbiome.  


**Application developer**: Na Eun Chin  
**Last updated**: April 24, 2026  

## Project Description 

BiomEat is a Flutter application that helps users track their weekly vegetable intake to achieve the goal of eating 30 unique plants per week for optimal gut health, as suggested by scientific research.

## Project Demonstration

https://youtu.be/HNYgQ7w1rSY 

## Key Features 

- **State Management:** Fully decoupled business logic and UI using **Riverpod**, featuring `StreamProvider` for real-time authentication gating and derived providers for mathematically safe UI rendering.
- **Dynamic Dashboard:** A reactive progress tracker that automatically calculates a rolling 7-day history of *unique* plants consumed, dynamically altering its UI state when the user surpasses their weekly goal.
- **Advanced UI/UX:** Custom bottom navigation, drag-and-drop gesture mechanics in the data entry (Pantry) page, interactive cards, and responsive form validation.

### Additional Key Features

- **Firebase Authentication:** Secure email/password login and user registration.
- **Multi-Tenant Local Storage:** Uses `SharedPreferences` with dynamically generated keys tied to Firebase User IDs, ensuring that different users logging in on the same device have completely isolated data environments.

## Installation

To run this project locally, please ensure you have the Flutter SDK installed and an Android/iOS emulator configured.

1. Open the project folder in your preferred IDE (VS Code or Android Studio).
2. Open your terminal and retrieve all required packages (including Riverpod and Firebase Core/Auth) by running:
```bash
flutter pub get
```
3. Start the app by running:
```bash
flutter run
```

## How to Use BiomEat 

1. If you don't have an account, sign up using an email and password. 
2. After creating an account, log in using the email and password. 
3. Submit a first vegetable log either by: 
    - Cliking on the 'Pantry' tab in the bottom navigation bar, OR 
    - Clicking on the 'Go to Pantry' button in the main dashboard.
4. In the Pantry screen, search the vegetables by filtering the list by vegetable color categories or typing in the vegetable in the search box. 
    - Click on the vegetable card to view details.
    - Click, hold, and drag the vegetable card into the plate to add them to the log. 
5. When ready to submit, click on 'Log Vegetables.'
6. Once you logged your vegetables, you can see your past entries in the 'History' tab in the bottom navigation bar. You will also notice the number of vegetables logged change in the 'Week Overview' section on the Dashboard screen. 
7. To log out, go to the 'Profile' tab from the bottom navigation bar. Click on the 'Log Out' button.

## Usage of Artificial Intelligence (AI) & Other Online Resources

- **Google Gemini** was used to:
    - Generate the initial JSON file data based on the model structure.
    - Aid debugging complex asynchronous errors (e.g., Firebase Stream states).
    - Facilitate the step-by-step installation and configuration of packages like the FlutterFire CLI.
- **Google Fonts** was used for custom fonts in this app.
- **Canva** was used for illustrations in the app. 

## Known Issues / Bugs

N/A

## Unfinished Tasks

- Profile tab currently does not have an interactive and dynamic: 
    - Personal Information page 
    - Favorite Veggies page
    - Privacy Policy page
 
## Future Enhancements

- Migrate data storage to the cloud for improved scalability.
- Add input validation to ensure weekly goals do not exceed the total number of unique vegetables in the app's database.

© 2026 [Na Eun Chin]. All Rights Reserved.
This project is for demonstration purposes only as a personal project. Unauthorized copying, modification, or distribution of this codebase is strictly prohibited.
