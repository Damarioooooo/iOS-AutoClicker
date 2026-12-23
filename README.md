# SimpleAutoClicker for iOS

An iOS tweak project for an in-app floating autoclicker overlay, currently configured for the Fun Run 3 injection workflow and built for arm64/arm64e.

## Implementation

The click engine and touch-event backend are adapted from [DYY-Studio/iOS-SimpleAutoClicker](https://github.com/DYY-Studio/iOS-SimpleAutoClicker) and its [ZSFakeTouch](https://github.com/DYY-Studio/ZSFakeTouch) dependency. Both upstream projects are MIT-licensed; see `LICENSE` and `LICENSE-ZSFakeTouch`.

The upstream implementation provides:
- Up to 10 independently enabled tap locations.
- Adjustable repeating interval (0.05–2.00 seconds).
- Persistent per-app tap locations and interval.
- Floating controls, tap indicators, and orientation handling.
- Synthetic touch events through ZSFakeTouch / KIF private UIKit and IOKit interfaces.

## Build

GitHub Actions downloads Theos and ZSFakeTouch, then builds an unsigned Debian package. Open **Actions** and download the `SimpleAutoClicker-package` artifact after a successful run.

## Important compatibility notes

This uses private iOS APIs and runtime hooking. It is not a supported public iOS feature and may fail or behave differently across iOS releases, app versions, injection loaders, and Unity input paths. The build completing does not prove that Fun Run 3 accepts the generated touch events. Test in a noncompetitive/private context first.

The tweak filter currently targets the `FunRun3` executable. If the installed IPA uses a different executable name or bundle identifier, the filter must match the actual app metadata. Feather's injection configuration must also load the tweak into the game process.

## Credits and licensing

- Original autoclicker UI and integration: adapted from DYY-Studio/iOS-SimpleAutoClicker (MIT).
- Touch synthesis: DYY-Studio/ZSFakeTouch (MIT), based on KIF.
