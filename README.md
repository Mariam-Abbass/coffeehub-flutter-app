# CoffeeHub — Flutter Coffee Shop App

A simple and elegant **coffee shop app** built with **Flutter**. Users can log in, browse a coffee menu, view coffee details, add items to a cart, and manage their cart — all wrapped in a warm brown-themed UI.

## Features

- **Login Screen** — a themed login page; the entered email is used to set the user's profile.
- **Home Screen** — a welcome banner and a grid menu of coffees.
- **Coffee Detail Screen** — shows the selected coffee with a "Popular" badge, description, price, and an "Add to Cart" button.
- **Profile Screen** — displays the logged-in user's info, with access to the cart and a logout option.
- **Cart Screen** — lists added coffees, calculates the total price, and lets users remove items.

## Screens

- Login
- Home (coffee menu grid)
- Coffee Details
- Profile
- Cart

## Flutter Concepts Used

- **Navigation** between multiple screens (`Navigator.push`, `pushReplacement`, `pushAndRemoveUntil`)
- **StatelessWidget** and **StatefulWidget** (`setState` for updating the cart)
- **GridView.builder** and **ListView.builder** for dynamic lists
- **Widgets** like Card, CircleAvatar, Stack, Positioned, AlertDialog, and gradients

## Tools & Technologies

- Flutter
- Dart

## How to Run

1. Make sure you have **Flutter** installed and set up on your system.
2. Create a new Flutter project (or use an existing one):
3. Replace the contents of `lib/main.dart` with the `main.dart` file from this repository.
4. Run the app:
