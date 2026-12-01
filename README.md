# URCLAIM LAUNCHER

Flutter Android companion launcher for Geometry Dash and the official Geode Android launcher.

## Play behavior

- **Geometry Dash:** checks that the full Geometry Dash app is installed, then opens the official Geode Android launcher using its documented `geode-launcher://main/launch` link. Geode is responsible for starting the game with the loader and enabled mods.
- **Geometry Dash Lite:** opens Lite normally. Geode does not support Lite.
- URCLAIM does not inject code into Geometry Dash, bundle a modified game, or independently load `.geode` files.

## Requirements for playing with mods

1. Install the full Geometry Dash app.
2. Install the official Geode Android launcher from [geode-sdk.org/install](https://geode-sdk.org/install).
3. Open URCLAIM and choose **Geometry Dash**. URCLAIM hands off to Geode.
4. Install only mods that list support for your Android ABI and your installed Geometry Dash/Geode versions.

The Geode launcher and Geode loader are separate components maintained by the Geode project. If Geode is missing, URCLAIM explains that it is required instead of silently launching an unmodded game.

## Build

The GitHub Actions workflow generates the Android project, copies the Flutter source and manifest, runs analysis, builds a release APK, and uploads it as the `urclaim-launcher-apk` artifact.

## Current feature status

- Game selection and app detection: implemented.
- Geode Android launcher hand-off: implemented.
- Actual mod loading: performed by the official Geode launcher/loader, not by URCLAIM itself.
- Mod Store, AI Creator, My Mods, Community, and Account services: still require their own real catalog, backend, storage, and account integrations.
