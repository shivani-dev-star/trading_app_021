# 021 Trading App

A Flutter-based trading application built as part of a mobile app development assignment. The app simulates a stock trading experience with live market price updates, watchlists, buy/sell orders, portfolio holdings, and order history.

## Features

### 1. Market
- Displays 10 stocks with LTP, price change, and percentage change.
- Simulated live market price updates.
- Configurable market feed speed: 1, 5, 10, and 50 ticks per second.
- Green/red price flash animation.
- Stock search functionality.
- Simulated NIFTY 50 index card.

### 2. Watchlist
- Create multiple watchlists.
- Rename and delete watchlists.
- Add and remove stocks.
- Reorder stocks using drag and drop.
- Live stock price updates.
- Local persistence using SharedPreferences.

### 3. Buy/Sell Orders
- Buy and sell stocks.
- Enter stock quantity.
- View current market price and estimated order value.
- Wallet balance validation.
- Holdings quantity validation before selling.
- Order execution using the latest available simulated price.

### 4. Holdings
- View owned stocks and quantities.
- Average purchase price and current market price.
- Current investment value.
- Profit and Loss (P&L) in amount and percentage.
- Sort holdings by symbol, current value, and P&L.
- Live portfolio valuation updates.

### 5. Order History
- View completed buy and sell orders.
- Stock symbol, quantity, execution price, and total order value.
- Orders are stored locally.

### 6. Wallet
- Initial wallet balance of ₹1,00,000.
- Balance updates after successful buy/sell transactions.
- Wallet balance persists after app restart.

## Tech Stack

- **Framework:** Flutter
- **Language:** Dart
- **State Management:** GetX
- **Architecture:** MVVM
- **Local Storage:** SharedPreferences
- **UI:** Material Design 3
- **Market Feed:** Custom simulated market feed

## Architecture

The application follows the MVVM architecture:

- **Model:** Represents stock, watchlist, holding, and order data.
- **View:** Displays the application UI.
- **ViewModel:** Handles UI state and business logic.
- **Repository:** Manages data operations and local persistence.
- **Services:** Handles market feed and storage operations.

## Project Structure

```text
lib/
├── bindings/
├── core/
│   ├── constants/
│   ├── services/
│   ├── theme/
│   ├── utils/
│   └── widgets/
├── data/
│   ├── models/
│   └── repositories/
├── features/
│   ├── market/
│   ├── watchlist/
│   ├── orders/
│   └── holdings/
├── routes/
└── main.dart
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Android Studio or VS Code
- Android Emulator or physical device

### Installation

1. Clone the repository:

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

2. Navigate to the project directory:

```bash
cd trading_app_021
```

3. Install dependencies:

```bash
flutter pub get
```

4. Run the application:

```bash
flutter run
```

## Testing

Run widget tests:

```bash
flutter test
```

Check code quality:

```bash
flutter analyze
```

## Market Data Disclaimer

This application uses simulated stock market data generated locally for demonstration and assignment purposes.

It does not connect to a real stock exchange or execute actual financial transactions. Stock prices and the simulated NIFTY index are not real-time market data.

## Data Persistence

The application uses SharedPreferences to store:
- Wallet balance
- Watchlists
- Holdings
- Order history

The saved data remains available after restarting the application.

## Author

Flutter Developer

## License

This project was developed for educational and assignment purposes.
## 📱 App Screenshots

### Market Screen
![Market Screen](screenshots/market_screen_ss.jpeg)

### Watchlist
![Watchlist](screenshots/watchlist.jpeg)

### Buy / Sell
![Buy Sell](screenshots/buy_sell.jpeg)

### Holdings
![Holdings](screenshots/holding.jpeg)

### Order History
![Order History](screenshots/order_history_ss.jpeg)

### Order Confirmation
![Order Confirmation](screenshots/order_confirmation.jpeg)

## 🎥 App Walkthrough

Watch the complete application walkthrough:

[021 Trading App - Demo Video](https://youtu.be/PNgKt5TtoNs)