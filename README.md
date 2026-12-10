# iOS Builder for Android

Write a SwiftUI app on an Android phone, test its logic in Swift, and get an `.ipa`.

| Route | Where it compiles | Status |
|---|---|---|
| **Cloud** (recommended) | GitHub's Mac with Xcode | Standard Xcode build |
| **On-phone** | Android, via Termux + Ubuntu + xtool | Experimental, may fail |

## Cloud route

In Termux (install it from F-Droid or its GitHub releases):

```bash
pkg install -y git gh unzip
termux-setup-storage
gh auth login
cd ~ && unzip ~/storage/downloads/ios-builder.zip && cd ios-builder
git init -b main && git add . && git commit -m "First commit"
gh repo create ios-builder --private --source=. --push
```

Then build and download the `.ipa`:

```bash
bash scripts/cloud-build.sh
```

After editing code, commit and run the same script again.

If git asks who you are, set `git config --global user.name` and `user.email`.

Private repos use your GitHub Actions minutes, and macOS minutes cost more
than Linux ones. Check your plan's limits. Public repos are free on standard runners.

## On-phone route (experimental)

xtool officially supports Linux, Windows (WSL) and macOS, **not Android**.
This runs its Linux build inside proot Ubuntu, which I have not tested.

You need an arm64 phone, a lot of free storage (Xcode alone is several GB),
and an Apple ID.

1. `bash scripts/setup-termux.sh`, then log in to Ubuntu as it prints.
2. Install Swift 6.4 from https://swift.org/install/linux
3. `bash scripts/setup-ubuntu.sh`
4. Download Xcode 27 `.xip` from Apple, then `xtool setup`
5. `bash scripts/build-local.sh`

## Testing

`bash scripts/test.sh` (inside Ubuntu with Swift) tests `Sources/AppCore`.
The cloud build runs the same tests first.
The SwiftUI screens cannot run on Android: there is no iOS simulator there.

## Installing the .ipa

The cloud `.ipa` is **unsigned**, so an iPhone will not install it as is.
Sign it with your own Apple ID using a sideloading tool such as AltStore or
Sideloadly (these need a computer for setup), or with a paid Apple Developer
account. Free Apple ID signatures expire after 7 days.

## Make it your app

- UI: `Sources/MyApp/`
- Logic and tests: `Sources/AppCore/`, `Tests/AppCoreTests/`
- Bundle ID: change it in **both** `project.yml` and `xtool.yml`
