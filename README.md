# GoBroker iOS — Feature-based MVVM

This project is reorganized around a feature-based MVVM structure. Existing demo screens and sample behaviours are retained, while presentation state, application services, networking and persistence are separated.

## Architecture

- **App/** — application entry point, dependency composition and environment selection.
- **Core/Network/** — reusable URLSession client, endpoint/request construction and API errors.
- **Core/Security/** — Keychain-backed token storage abstraction.
- **Core/Storage/** — local persistence for saved property IDs.
- **Features/** — feature modules, each with Models, Services/Repositories, ViewModels and Views.
- **Resources/** — asset catalog.
- **Shared/** — reusable UI components and styles as the app grows.

## Current demo behaviour

- Email login: `test@gobroker.in` / `Test@1234`
- OTP: `123456`
- Registration: local validation and demo token
- Properties: sample in-memory repository
- Backend diagnostics: GET `https://jsonplaceholder.typicode.com/users`
- Saved properties: persisted in UserDefaults
- Access token: stored in Keychain

**Important:** JSONPlaceholder is only a public demo API. It does not provide GoBroker authentication, registration, OTP, password reset, property listing or enquiry APIs. `DemoAuthService` and `SamplePropertyRepository` are intentionally demo implementations. Replace them with real backend implementations when API contracts are available.

## Dependency injection

`AppContainer` is the composition root. It creates services and repositories and exposes them to the app. The same app-level `AuthStore` instance is injected into login, sign-up and OTP ViewModels so successful authentication updates the root navigation state.

## Xcode project

A standard `GoBroker.xcodeproj/project.pbxproj` has been added with a file-system-synchronized `GoBroker` source group. Open `GoBroker.xcodeproj` in Xcode 16 or later. The previous nonstandard `project.xcproj` descriptor is retained for reference; Xcode uses `project.pbxproj`.

## Suggested next steps

1. Replace `DemoAuthService` with a backend-backed `RemoteAuthService`.
2. Add request/response DTOs and endpoint definitions for the actual GoBroker API.
3. Replace `SamplePropertyRepository` with a remote property repository.
4. Add unit tests for ViewModels, repositories and Keychain token storage.
5. Add navigation routing and feature-level tests as the app grows.
