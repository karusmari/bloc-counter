# Bloc Counter – Flutter State Management Reference

This is a Flutter application that implements a simple counter using the **BLoC (Business Logic Component)** pattern. This project serves as a clean reference implementation for the company's standardized state management approach.

## 🚀 Learning Objectives
The goal of this project is to demonstrate:
* **Separation of Concerns**: Keeping business logic entirely separate from the UI.
* **Event-Driven Architecture**: Using Streams and Sinks to handle data flow.
* **Reactive UI**: Efficiently rebuilding the UI using `BlocBuilder` and `BlocProvider`.
* **Traceability**: Monitoring app behavior globally using `BlocObserver`.

## 🏗️ Project Structure
The app follows a strict directory layout to ensure scalability:

```text
lib/
├── bloc/
│   ├── counter_bloc.dart      # Business logic and state transitions
│   ├── counter_event.dart     # Definitions of user actions (Events)
│   └── counter_observer.dart  # Global logging for BLoC activities
├── widgets/
│   └── home_page.dart         # UI components and view layer
└── main.dart                  # App entry point and BlocProvider setup
```

## Key Components

BlocProvider: Provides the instance of CounterBloc to the widget tree.

BlocBuilder: Listens to state changes and rebuilds the UI only when necessary.

BlocObserver: Intercepts all transitions and events globally for easy debugging in the console.

Events: Simple enum definitions representing user intentions (Increment/Decrement).

## The BLoC Flow (Visualized)
UI (View): User taps the + button.

Event: The UI adds a signal: context.read<CounterBloc>().add(CounterEvent.increment).

Bloc (Logic): The Bloc receives the event, calculates the new value (state+1).

State (Output): The Bloc emits the new integer state.

Rebuild: BlocBuilder detects the new state and updates the text on the screen.

## Getting started 

1. Ensure you have Flutter installed.

2. Clone the repository.

3. Install dependencies:
```bash
flutter pub get
```

4. Run the app:
```bash
flutter run
```