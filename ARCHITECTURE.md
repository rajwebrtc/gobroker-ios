# GoBroker architecture migration

## What changed
- Reorganized source into `App`, `Core`, `Features`, `Shared`, and `Resources`.
- Added feature-level ViewModels for login, sign-up, OTP, forgot password, home and backend diagnostics.
- Added a shared URLSession-based API client and typed endpoint/error models.
- Added repository/service protocols so demo implementations can be replaced by backend implementations.
- Centralized dependency construction in `AppContainer`.
- Kept the single shared `AuthStore` injected into login, sign-up and OTP flows.
- Kept saved property IDs in UserDefaults and the access token in Keychain.
- Retained demo credentials and clearly marked demo-only functionality.
- Added a standard Xcode `project.pbxproj` using a synchronized source folder.

## Open in Xcode
1. Unzip the archive.
2. Open `gobroker-ios/GoBroker.xcodeproj` (not an individual Swift file).
3. Select the GoBroker scheme and an iPhone simulator.
4. Check the Signing & Capabilities team if Xcode requests signing.
5. Build and run.

## Demo credentials
- Email: `test@gobroker.in`
- Password: `Test@1234`
- OTP: `123456`

## API configuration
Debug currently points to JSONPlaceholder (`https://jsonplaceholder.typicode.com`) for the backend connectivity screen. Staging and production values are placeholders and should be changed to real URLs before release. JSONPlaceholder does not implement GoBroker authentication or property APIs.

## Validation limitation
The archive was syntax-parsed with Swift's frontend, but this environment does not include Apple's Xcode/iOS SDK, so an iOS simulator build could not be run here. Please build once in Xcode on macOS after opening the project.
