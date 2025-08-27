# RickAndMortyDex (SwiftUI + MVVM)

A simple SwiftUI app that lists Rick & Morty characters (List → Detail) with loading & error states, pagination, and clean MVVM.

## What it does
- Fetches characters from a public API
- Shows a paginated List and a Detail screen per character
- Robust error handling (offline, HTTP status, decoding)
- Loading states for content and images
- Optional TabView (Home / About)

## API (cited)
- List endpoint: `https://rickandmortyapi.com/api/character`
- Detail endpoint: `https://rickandmortyapi.com/api/character/{id}`
- Docs: https://rickandmortyapi.com/

## How to run
- Xcode 15 or newer
- iOS 16.0 target or later
- Open the project and run on Simulator or device

## Architecture
- **MVVM**
  - Models: `RMCharacter`, `CharacterPage`, `PageInfo`
  - ViewModel: `CharacterListViewModel`
  - Views: `CharacterListView`, `CharacterDetailView`, `CharacterRowView`, `ErrorView`, `RootTabView`
- **Networking**: `APIClient` (URLSession + JSONDecoder, ISO8601 dates with fractional seconds support)
- **Error handling**: User-friendly messages for offline/status/decoding

## Files of interest
- `Networking/APIClient.swift`
- `ViewModels/CharacterListViewModel.swift`
- `Views/CharacterListView.swift`
- `Views/CharacterDetailView.swift`
- `Views/CharacterRowView.swift`
- `Views/ErrorView.swift`
- `Views/RootTabView.swift`

## Accessibility & Design
- System Dynamic Type fonts, clear hierarchy and spacing
- VoiceOver labels for rows/images; respectful of Dark Mode

## Requirements mapping
- GET + meaningful fields: `APIClient.get` → `CharacterListViewModel.loadPage`
- 2-level nav: `CharacterListView` → `CharacterDetailView`
- Loading: `ProgressView` during fetch & images
- Errors: `ErrorView` (offline/status/decoding)
- MVVM: `ViewModels/*` + `Views/*`
- Clean Code: single responsibility, small views, comments

## Credits
Public API by https://rickandmortyapi.com/

## License
For educational purposes.
