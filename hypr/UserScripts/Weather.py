#!/usr/bin/env python3
import requests
import json
import os

# Hava durumu ikonları
weather_icons = {
    "sunny": "󰖙",   # Güneşli
    "clear": "󰖔",   # Açık
    "cloud": "",   # Bulutlu
    "fog": "",     # Sis
    "rain": "",    # Yağmur
    "shower": "",  # Sağanak
    "snow": "",    # Kar
    "ice": "",     # Buz
    "storm": "",   # Fırtına
    "default": "", # Bilinmeyen
}

# Hava durumu çevirisi (İngilizce → Türkçe)
weather_tr = {
    "Sunny": "Güneşli",
    "Clear": "Açık",
    "Partly cloudy": "Parçalı bulutlu",
    "Cloudy": "Bulutlu",
    "Overcast": "Kapalı",
    "Mist": "Sisli",
    "Fog": "Sis",
    "Patchy rain possible": "Ara sıra yağmur",
    "Patchy snow possible": "Ara sıra kar",
    "Patchy sleet possible": "Ara sıra sulu kar",
    "Patchy freezing drizzle possible": "Ara sıra donan çiseleme",
    "Thundery outbreaks possible": "Yıldırımlı fırtına olasılığı",
    "Blowing snow": "Kar fırtınası",
    "Blizzard": "Tipi",
    "Freezing fog": "Donan sis",
    "Patchy light drizzle": "Hafif ara çiseleme",
    "Light drizzle": "Hafif çiseleme",
    "Heavy drizzle": "Yoğun çiseleme",
    "Patchy light rain": "Hafif ara yağmur",
    "Light rain": "Hafif yağmur",
    "Moderate rain": "Orta şiddette yağmur",
    "Heavy rain": "Yoğun yağmur",
    "Torrential rain": "Sağanak",
    "Light snow": "Hafif kar",
    "Moderate snow": "Orta şiddette kar",
    "Heavy snow": "Yoğun kar",
    "Ice pellets": "Buz taneleri",
    "Light sleet": "Hafif sulu kar",
    "Moderate or heavy sleet": "Orta/yoğun sulu kar",
    "Light rain shower": "Hafif sağanak",
    "Moderate or heavy rain shower": "Orta/yoğun sağanak",
    "Light snow shower": "Hafif kar sağanağı",
    "Moderate or heavy snow shower": "Orta/yoğun kar sağanağı",
    "Thunderstorm": "Gökgürültülü fırtına",
}

# Şehir (kendi şehrini yazabilirsin)
CITY = "Siirt"

# wttr.in API'si
url = f"https://wttr.in/{CITY}?format=j1&lang=tr"

try:
    data = requests.get(url, timeout=5).json()

    # Güncel sıcaklık
    temp = data["current_condition"][0]["temp_C"]
    status = data["current_condition"][0]["weatherDesc"][0]["value"]

    # Status'u Türkçeye çevir
    status_tr = weather_tr.get(status, status)  # Eğer çevirisi yoksa İngilizce bırak

    # İkon seçimi
    status_lower = status.lower()
    if "sunny" in status_lower:
        icon = weather_icons["sunny"]
    elif "clear" in status_lower:
        icon = weather_icons["clear"]
    elif "cloud" in status_lower:
        icon = weather_icons["cloud"]
    elif "fog" in status_lower:
        icon = weather_icons["fog"]
    elif "rain" in status_lower:
        icon = weather_icons["rain"]
    elif "shower" in status_lower:
        icon = weather_icons["shower"]
    elif "snow" in status_lower:
        icon = weather_icons["snow"]
    elif "ice" in status_lower:
        icon = weather_icons["ice"]
    elif "storm" in status_lower or "thunder" in status_lower:
        icon = weather_icons["storm"]
    else:
        icon = weather_icons["default"]

    # Diğer bilgiler
    feels_like = data["current_condition"][0]["FeelsLikeC"]
    humidity = data["current_condition"][0]["humidity"]
    wind = data["current_condition"][0]["windspeedKmph"]

    # Tooltip Türkçe
    tooltip_text = f"{status_tr}\nSıcaklık: {temp}°C (Hissedilen: {feels_like}°C)\nRüzgar: {wind} km/h\nNem: {humidity}%"

    # Waybar JSON çıktısı
    out_data = {
        "text": f"{icon} {temp}°C",
        "alt": status_tr,
        "tooltip": tooltip_text,
        "class": "weather"
    }

    print(json.dumps(out_data))

    # Cache dosyası
    simple_weather = f"{icon} {status_tr}\nSıcaklık: {temp}°C (Hissedilen: {feels_like}°C)\nRüzgar: {wind} km/h\nNem: {humidity}%"
    with open(os.path.expanduser("~/.cache/.weather_cache"), "w") as f:
        f.write(simple_weather)

except Exception as e:
    out_data = {"text": "N/A", "alt": "Hata", "tooltip": str(e), "class": "weather"}
    print(json.dumps(out_data))

