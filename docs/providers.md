# Providers

## Wake word
Picovoice Porcupine
Continuously listens for the wake word and triggers listen mode.

## Speech to text
OpenAI Whisper
Converts the recorded audio into text.

## Intent parsing
Anthropic Claude
Returns a small JSON object with intent and slots.

Intent examples
1. play with query
2. pause
3. resume
4. next
5. previous
6. volume with value
7. weather with city
8. joke
9. shutdown_request

## Weather
OpenWeatherMap
Returns current conditions and temperature for a city.

## Music search and queue
ytmusicapi
Used for search and for building a watch playlist queue.
Radio mode uses a watch playlist with radio enabled.

## Text to speech
gTTS
Speaks confirmations and short responses.
While speaking, music volume should duck and then restore.

## Failure behavior
1. If Bluetooth is not connected, fall back to Whisplay audio
2. If STT fails, ask to repeat
3. If intent parse fails, ask to repeat
4. If playback fails, skip to next and speak a short message
