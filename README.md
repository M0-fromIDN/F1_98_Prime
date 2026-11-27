# Gridline 98

A responsive Flutter guide to the 1998 Formula One drivers and teams.

- Phones and tablets use a compact, searchable driver list.
- Desktop uses a photo-led driver grid.
- Switch between dark and light themes from either the list or profile screen.
- Driver profiles include season highlights, statistics, and related photos.
- Save favorite drivers and filter by constructor.

The list and profile lead image use the latest available driver portraits from
Wikipedia. Profile galleries search Wikimedia Commons for race and car photos
from 1998, and show them only when the file metadata confirms the season and
driver or car. Photo credits and license names are shown below gallery images.
Images require an internet connection; when a matching image is unavailable,
the app shows a labeled placeholder rather than an unrelated photo.

## Run

```powershell
flutter pub get
flutter run -d chrome
```

Run `flutter test` for the widget tests. For Android, iOS, or Windows, choose
the corresponding Flutter device. Windows desktop builds require Visual Studio
with the C++ desktop development workload installed.
