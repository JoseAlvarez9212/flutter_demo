# Pokedex App

A Flutter application that consumes the [PokéAPI](https://pokeapi.co/) to display a list of Pokémon and their details.  
Built with **Clean Architecture + BLoC + getIt**.

---

## 🚀 Features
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

## 🛠️ Technologies
- Flutter (stable)
- Dart
- flutter_bloc (BLoC pattern)
- get_it (dependency injection)
- http or dio (network client)
- json_serializable + build_runner (model codegen)
- equatable (value comparisons)

---

## 📂 Project structure
lib/
├── core/
│    ├── utils/        # Common functions (e.g., typeColor)
│    ├── error/        # Error handling
│    └── network/      # HTTP configuration
│
├── features/
│    └── pokedex/
│         ├── data/        # models, repositories, datasources
│         ├── domain/      # entities, usecases, interfaces
│         └── presentation/
│              ├── bloc/   # BLoC, states, events
│              ├── screens # Screens (e.g., DetailScreen)
│              └── widgets # Reusable widgets
│
├── injection.dart     # getIt configuration
└── main.dart          # App entry point


---

## ⚙️ Installation

```bash
git clone https://github.com/yourusername/pokedex_app.git
cd pokedex_app
flutter pub get
flutter run
