# Glasscast AI Context

## Build and Test Commands
- **Build**: `xcodebuild -project Glasscast.xcodeproj -scheme Glasscast -configuration Debug -sdk iphonesimulator build`
- **Test**: `xcodebuild -project Glasscast.xcodeproj -scheme Glasscast -configuration Debug -sdk iphonesimulator test`

## Code Style Guidelines
- **Architecture**: MVVM with clean separation of concerns.
- **UI Framework**: SwiftUI with iOS 26 Liquid Glass components.
- **Naming**: UpperCamelCase for types, lowerCamelCase for variables and functions.
- **Formatting**: 4-space indentation, standard Swift style.
- **Error Handling**: Use descriptive error types and provide feedback in the UI.
- **Security**: Store sensitive credentials in `Config.xcconfig` and access via `AppConfig`.

## Project Structure
- `Glasscast/Config/`: Configuration and API keys.
- `Glasscast/Core/`: Base components and utilities.
- `Glasscast/Managers/`: Service layer (Supabase, Weather).
- `Glasscast/Models/`: Data models.
- `Glasscast/ViewModels/`: Logic and state management.
- `Glasscast/Views/`: SwiftUI components and logic.
