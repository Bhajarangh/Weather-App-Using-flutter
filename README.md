# 🌦️ Weather App Using Flutter

A simple and responsive weather app built with Flutter and the OpenWeatherMap API.  
It displays current temperature, hourly forecasts, and additional weather details like humidity, pressure, and wind speed.


## 🚀 Features

- Live current weather updates
- Hourly forecast cards
- Additional info (humidity, pressure, wind)
- Clean, modern UI with custom styling
- Organized and modular Flutter code


## 📁 Project Structure

```
weather_app/
├── lib/
│   ├── Hourly_Forecast_Iteam.dart       # Widget for hourly forecast display
│   ├── Secrets.dart                      # API key for OpenWeatherMap
│   ├── additional_Info_Iteam.dart        # Widget for humidity, wind, pressure
│   ├── main.dart                         # App entry point
│   └── weather_screen.dart               # Main screen layout and logic
│
├── assets/
│   └── clouds.png                        # Local image asset
│
├── .gitignore                            # Git ignore rules
├── pubspec.yaml                          # Project configuration
├── README.md                             # Project documentation
```

## 🛠️ Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/Bhajarangh/Weather-App-Using-flutter.git
cd Weather-App-Using-flutter
```

### 2. Add your OpenWeatherMap API key

Open `lib/Secrets.dart` and add your key:

```dart
const openWeatherAPIKey = 'YOUR_API_KEY_HERE';
```

### 3. Install dependencies

```bash
flutter pub get
```

### 4. Run the app

```bash
flutter run
```


## 🔗 API Used

- [OpenWeatherMap API](https://openweathermap.org/api)


## 👤 Author

Created by [Bhajarangh](https://github.com/Bhajarangh)
