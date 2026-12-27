# GoBroker iOS

Real estate marketplace app (Buy / Rent / Sell) for iPhone, built with Swift and SwiftUI.

## Requirements
- Mac with a current Xcode
- iPhone simulator (for example iPhone 18 Pro)

## Run the app
1. Clone the repo and open `GoBroker.xcodeproj` in Xcode.
2. Choose the **Development** scheme at the top.
3. Press Cmd + R.

## Environments
Schemes: Development, Staging, Production. Each uses its own file in `Configurations/` with a `BASE_URL` value.
In `.xcconfig` files write URLs like `http:/$()/server:8080` (the `$()` stops `//` being read as a comment).
The URL is read from Info.plist by `AppEnvironment.swift`.

## What works now
- Sign up (saves the user to the backend)
- User lookup by id and by email (Backend test screen)
- Property list, detail, search, filters, save, post with photo (sample data, not saved to the server yet)
- Secure token storage in the Keychain
- Google sign-in window and Sign in with Apple button (backend endpoints still pending)

## Development only (remove before release)
- Hardcoded login: mobile OTP `123456`, or email `test@gobroker.in` with `Test@1234`
- App Transport Security exception for plain http
- "Test backend" screen on the login page

## Waiting for the backend
- Login, OTP and token endpoints
- Google and Apple login endpoints
- Property and enquiry endpoints, photo upload
- HTTPS and login protection on the user endpoints

## Project structure
- `GoBroker/`: app source (screens, services, models)
- `Configurations/`: xcconfig files for each environment
