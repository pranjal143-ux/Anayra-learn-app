# Anayra's Grade 1 Adventure

Flutter + Flame-ready learning game for Finnish-English Grade 1 entrance preparation.

## Curriculum basis
The first playable KOTI world is based on the supplied entrance-preparation sources: listening and doing, listening/drawing/colouring, stories and oral answers, patterns, counting, smallest/largest, missing numbers, rhyming, first sounds, categorisation and Finnish/English questions. The broader workbook uses themes including koti, koulu, ruoka, vaatteet, eläimet, leikit, sää, perhe and puisto.

## Run locally
1. Install Flutter SDK.
2. `flutter pub get`
3. `flutter run`

## Cloud APK
Connect this repository to Codemagic and build an Android APK. The project is intentionally structured so the same repository can later produce an Android App Bundle (AAB), iOS build and web build.

## Current prototype
KOTI has 12 interactive activities. Other worlds are shown as locked preview cards. Flame is included as the game-engine dependency; richer Flame scenes/animations can be added in the next implementation phase.
