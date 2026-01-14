# Environment

## Goal
All configuration comes from env variables.
No real values belong in the repo.

## File locations
Local dev uses .env
Device uses /etc/musicbuddy/musicbuddy.env

## Required keys
PORCUPINE_KEY
OPENAI_API_KEY
ANTHROPIC_API_KEY
WEATHER_API_KEY

## Identity
KID_NAME
WAKE_WORD
WEATHER_CITY

## Bluetooth
BT_AUTO_CONNECT
BT_HEADPHONES_MAC
BT_SPEAKER_MAC
BT_DEFAULT_DEVICE
BT_CONNECT_PROFILE

## Music
MUSIC_PROVIDER
YTM_AUTH_FILE

## Power
LOW_BATTERY_THRESHOLD
SHUTDOWN_CONFIRM_TIMEOUT_SEC

## Logging
LOG_LEVEL

## Logging rule
Never log secret values.
If you must confirm a key is present, log only the last 4 characters.
