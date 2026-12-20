#!/usr/bin/env bash
# Turn this seed into your own app.
# Usage: ./setup.sh MyApp com.yourname [DEVELOPMENT_TEAM_ID]
set -euo pipefail
NAME="${1:?usage: ./setup.sh <AppName> <bundleIdPrefix> [teamId]}"
PREFIX="${2:?usage: ./setup.sh <AppName> <bundleIdPrefix> [teamId]}"
TEAM="${3:-}"
LOWER="$(echo "$NAME" | tr '[:upper:]' '[:lower:]')"
command -v xcodegen >/dev/null || { echo "install xcodegen first: brew install xcodegen"; exit 1; }

rm -rf SeedApp.xcodeproj
mv SeedApp "$NAME"
mv SeedAppTests "${NAME}Tests"
mv "$NAME/SeedAppApp.swift" "$NAME/${NAME}App.swift"
mv "${NAME}Tests/SeedAppTests.swift" "${NAME}Tests/${NAME}Tests.swift"

sed -i '' "s/SeedApp/${NAME}/g; s/com\.example\.seedapp/${PREFIX}.${LOWER}/g; s/com\.example/${PREFIX}/g; s/DEVELOPMENT_TEAM: \"\"/DEVELOPMENT_TEAM: \"${TEAM}\"/" project.yml
sed -i '' "s/SeedApp/${NAME}/g" "$NAME"/*.swift "${NAME}Tests"/*.swift

xcodegen generate
rm -- "$0"
echo "Done. Open ${NAME}.xcodeproj"
