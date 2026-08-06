# Pokedex App

A Flutter application that consumes the [PokéAPI](https://pokeapi.co/) to display a list of Pokémon and their details.  
Built with **Clean Architecture + BLoC + getIt**.

---

## Quick Start

### 1. Install Dependencies
```bash
flutter pub get
```

### 2. Generate Code
```bash
dart run build_runner build --delete-conflicting-outputs
```

### 3. Run the App
```bash
# Development environment (default)
flutter run
```

---

## Features
- [Pokémon list](ca://s?q=Pokemon_list) with infinite scroll.
- [Search bar](ca://s?q=Pokemon_search_bar) to quickly find Pokémon by name.
- [Detail screen](ca://s?q=Pokemon_detail_screen) including:
  - Normal and shiny sprites.
  - Dynamic type colors.
  - Abilities.
  - Weight and height.
- [State management](ca://s?q=Bloc_in_Flutter) using BLoC.
- [Dependency injection](ca://s?q=getIt_in_Flutter) with getIt.

---

## Key Dependencies

| Package | Purpose |
|---------|---------|
| `flutter_bloc` | State management |
| `dio` + `retrofit` | HTTP client & API integration |
| `auto_route` | Type-safe navigation |
| `get_it` | Dependency injection |
| `dartz` | Functional programming (Either) |
| `equatable` | Value equality |

---

## Project structure
```
lib/
 ├── core/
 │    ├── utils/        # Common functions (e.g., typeColor)
 │    ├── error/        # Error handling
 │    └── network/      # HTTP configuration
 │
 ├── features/
 │    └── pokedex/
 │         ├── data/
 │         │    ├── models/        # Models for API responses
 │         │    ├── repositories/  # Repositories implementing data logic
 │         │    └── datasources/   # Datasources for API calls
 │         │
 │         ├── domain/
 │         │    ├── entities/      # Entities (pure business objects)
 │         │    ├── usecases/      # UseCases like GetPokemonDetail
 │         │    └── repositories/  # Repository interfaces
 │         │
 │         └── presentation/
 │              ├── bloc/          # Bloc classes, states, events
 │              ├── screens/       # Screens (e.g., DetailScreen, ListScreen)
 │              └── widgets/       # Reusable widgets (e.g., SearchBar)
 │
 ├── injection.dart     # getIt configuration
 └── main.dart          # App entry point
 ```