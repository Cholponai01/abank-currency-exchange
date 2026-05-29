# A Bank Flutter — Currency Exchange

Production-ready Flutter application for **A Bank** (ТЗ): live exchange rates, currency conversion, and local conversion history. Built with **Clean Architecture**, a **feature-first** layout, and **A Bank** branding aligned with [abank.kg](https://abank.kg).

## Features

### Exchange Rates
- Live rates for **KGS**, **USD**, **EUR**, **RUB**
- Selectable base currency (chip selector)
- Pull-to-refresh for fresh server data
- **Partial loading** — only the rates list reloads when changing base currency; hero banner and chips stay visible
- Full-screen loading on first app open only
- Error handling with retry

### Converter
- Source / target currency selection
- Instant conversion (server rates)
- Swap currencies, input validation, decimal formatting
- Save conversion to history via **Convert** button

### History
- Last **10** conversions stored in **Hive**
- Persists across app restarts
- Clear history with confirmation

### Splash screen
- Branded launch screen with official **A Bank** logo on white background
- Short fade-in animation, then navigates to the main app
- Native splash (Android/iOS) via `flutter_native_splash`

## Architecture

| Layer | Responsibility |
|-------|----------------|
| **Domain** | Entities, repository contracts, use cases |
| **Data** | Remote datasources, DTOs, mappers, repository implementations |
| **Presentation** | Cubits, freezed states, pages, widgets |

```
lib/
├── core/                    # Theme, Dio, errors, shared widgets
├── features/
│   ├── currency/            # Rates, converter, history
│   └── splash/              # Launch screen
├── injection/               # get_it + injectable
├── router/                  # auto_route
└── main.dart
```

### Data flow

```
UI → Cubit → UseCase → Repository → RemoteDataSource → API
                              ↘ ConversionHistory → Hive (history only)
```

## Tech stack

| Category | Package |
|----------|---------|
| State management | `flutter_bloc` (Cubit) |
| Networking | `dio` + logging & error interceptors |
| DI | `get_it`, `injectable` |
| Models | `freezed`, `json_serializable` |
| Local storage | `hive` / `hive_flutter` (history only) |
| Routing | `auto_route` |
| Functional helpers | `dartz` (`Either`) |
| Connectivity | `connectivity_plus` |
| Native splash | `flutter_native_splash` |

## APIs

Rates are always fetched from the network (no currency cache).

- **Frankfurter** — [frankfurter.app](https://www.frankfurter.app/) for USD / EUR
- **Open ER API** — [open.er-api.com](https://open.er-api.com/) for **KGS**, **RUB**, and fallback

## UI / Branding

- Colors: primary green `#007A3D`, accent `#8DC63F`
- Material 3 light theme
- `AbankLogo`, `AbankAppBar`, gradient hero on Rates screen
- Logo asset: `assets/images/abank_logo.png`

## Getting started

### Prerequisites

- Flutter SDK `>=3.11.0`
- Dart SDK `>=3.11.0`

### Install

```bash
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run flutter_native_splash:create
```

### Run

```bash
flutter run
```

### Code generation (after model / route / DI changes)

```bash
dart run build_runner build --delete-conflicting-outputs
```

Watch mode:

```bash
dart run build_runner watch --delete-conflicting-outputs
```

### Quality checks

```bash
flutter analyze
flutter test
```

## Project structure

```
lib/
├── core/
│   ├── constants/
│   ├── errors/
│   ├── interceptors/
│   ├── network/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── features/
│   ├── currency/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── splash/
│       └── presentation/
├── injection/
├── router/
└── main.dart
assets/
└── images/
    └── abank_logo.png
```

## Design decisions

- **No exchange-rate cache** — rates always come from the server; history only is stored locally
- **Singleton Cubits** at shell level + `AutomaticKeepAliveClientMixin` so tab switches do not reset state
- **List-only loading** when changing base currency on the Rates screen
- **Either&lt;Failure, T&gt;** at repository boundaries
- **AppStrings** — no hardcoded UI copy in widgets

## License

Private practice project — not published to pub.dev.
