# iOS SwiftUI Template

A plain, buildable SwiftUI iOS app to start new projects from. No dependencies, no signing team baked in.

- SwiftUI + `NavigationStack`, Swift 6, iOS 17+
- Unit test target included
- Project generated from `project.yml` with [XcodeGen](https://github.com/yonaskolb/XcodeGen), and the generated `SeedApp.xcodeproj` is committed so it opens right away
- Starter structure comes from the boilerplate of my notetaker app [Verbatim](https://github.com/thanmaisai/verbatim)

## Use it

```bash
cp -R iOS-SwiftUI-template ~/Developer/MyApp
cd ~/Developer/MyApp
brew install xcodegen          # once
./setup.sh MyApp com.yourname  # optional 3rd arg: Apple developer team ID
open MyApp.xcodeproj
```

`setup.sh` renames the app, targets, folders and bundle IDs, regenerates the Xcode project, then deletes itself.

## Build from the command line

```bash
xcodebuild test -project MyApp.xcodeproj -scheme MyApp \
  -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

## Structure

```
project.yml          # XcodeGen spec: targets, bundle IDs, deployment target
SeedApp/             # app source (SeedAppApp.swift, ContentView.swift, Assets)
SeedAppTests/        # unit tests
setup.sh             # rename + regenerate
```

To add a Swift package or an Info.plist permission, edit `project.yml` and run `xcodegen generate`.
