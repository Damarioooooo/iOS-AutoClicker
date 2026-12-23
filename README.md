# iOS AutoClicker

Experimental iOS tweak project for a movable on-screen target and floating controls.

## Target
- iPad (A16), arm64 / arm64e
- iOS/iPadOS deployment target 14.0; built against the SDK available on the GitHub Actions runner
- Theos / MobileSubstrate-compatible tweak

## Current implementation status
The current source provides a UIKit floating panel, draggable target, interval/duration fields, and start/stop UI state.

**Important:** the Start button is currently UI-only. It does not synthesize touches. iOS has no supported public API for an injected app-wide autoclicker to send arbitrary touches into another app. A compatible touch-injection backend must be implemented and tested before this can be called a working autoclicker. A successful compile alone does not prove taps work.

## Build
Push to `main` or manually run the **Build iOS dylib** workflow. GitHub Actions installs Theos and builds a package artifact. The package is not signed for your personal device; signing/injection is a separate step.

## Controls
- Floating panel appears automatically after launch.
- Drag the blue target to position it.
- Set interval in milliseconds and duration in seconds.
- Start/Stop currently changes the UI state only.
