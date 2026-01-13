Counter Task

This is a simple Flutter counter application built using the Provider state management package. The app demonstrates how to manage and update state efficiently across widgets using ChangeNotifier and Consumer.

Features

Increment counter value

Decrement counter value

Reset counter to zero

State management using Provider

Clean and simple UI

Technologies Used

Flutter

Dart

Provider package

Material UI

How It Works

CounterProvider handles the counter logic using ChangeNotifier.

CounterScreen listens to state changes using Consumer<CounterProvider>.

UI updates automatically whenever the counter value changes.

Key Concepts Used

Provider for state management

Consumer widget for rebuilding UI on state change

Stateless UI updates without calling setState

Sample Code Logic

increment() increases the counter value

decrement() decreases the counter value

reset() sets the counter back to zero

Setup Instructions

Clone the repository

Run flutter pub get

Make sure Provider is added in pubspec.yaml

dependencies:
provider: ^6.0.0


Wrap your app with ChangeNotifierProvider in main.dart

ChangeNotifierProvider(
create: (_) => CounterProvider(),
child: MyApp(),
)


Run the app using flutter run

Learning Purpose

This project is ideal for beginners who want to learn:

Provider state management

Widget rebuilding using Consumer

Clean separation of UI and logic

Author

Developed by Shaukat Ullah