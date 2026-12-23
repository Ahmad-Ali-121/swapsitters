# Swapsitters

A care-swap network for families: trade childcare, rides and pet visits with
trusted families nearby, paid in Care Points instead of money.

Built with Flutter, Supabase and Firebase.

## Repository layout

```
apps/
  family_app/        the app families use (Android + web)
```

More apps and shared packages are added here as the project grows.

## Architecture

MVVM, organised by feature. Every feature has the same three folders:

```
lib/features/<feature>/
  ui/                what the user sees
    views/             whole screens
    widgets/           small pieces of a screen
    view_models/       state and actions for a screen
  domain/            business rules, plain Dart (no Flutter, no backend)
    models/            the app's own data classes
    repositories/      abstract repository classes
  data/              talking to the outside world
    repositories/      the real repositories
    services/          raw server calls
    models/            the JSON shapes from the server
```

Each layer talks only to the next one:

```
View -> ViewModel -> Repository -> Service -> server
```

`domain` depends on nothing. `ui` and `data` both depend on `domain`.

## Running the family app

```
cd apps/family_app
flutter run -d chrome
```

## Tests

```
cd apps/family_app
flutter test
```
