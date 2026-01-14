# MusicBuddy

## Mission
Build a streaming music player for a child with a voice first AI assistant.
Target device is Raspberry Pi Zero 2 W with Whisplay HAT and PiSugar 3.

## Success criteria
1. App starts automatically at boot
2. Bluetooth headphones connect automatically at boot
3. Wake word triggers listening reliably
4. Voice requests play music fast
5. Audio plays without stutter
6. Battery state is visible and low battery mode starts at 10 percent
7. Shutdown is confirmed by voice or button

## Core APIs
1. Picovoice Porcupine for wake word
2. OpenAI Whisper for speech to text
3. Anthropic Claude for intent parsing
4. OpenWeatherMap for weather
5. ytmusicapi for YouTube Music search and radio playlists
6. gTTS for text to speech

## Hardware buttons
Whisplay HAT has 1 button.
PiSugar 3 has 2 buttons.
Power button is reserved for power behavior.
Custom button is available to trigger app actions.

## Button contract
Whisplay button is Select.
PiSugar custom button is Back.
Long press on PiSugar custom button opens Power menu.

## Secrets and safety
1. Never commit real keys
2. Never print secret values in logs
3. Never paste real keys into diffs or chat
4. Keys live in local .env and on device in /etc/musicbuddy/musicbuddy.env

## Standards
1. Prefer Python for lower overhead on Zero 2 W
2. Prefer a simple state machine for UI
3. Prefer explicit audio device selection
4. Prefer scripts for every bring up step
5. Any change must be verifiable on device

## Definition of done for any change
1. scripts/doctor.sh passes
2. Bluetooth is connected to the preferred device or fallback is selected
3. Wake word works
4. A play request starts audio quickly after intent parse
5. No crash loop in journalctl

## If uncertain
1. Run scripts/doctor.sh
2. Isolate one layer
3. Fix the smallest thing
4. Re run the check
