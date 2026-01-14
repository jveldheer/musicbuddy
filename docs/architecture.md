# Architecture

## Overview
MusicBuddy is a single device app managed by systemd. It owns UI, audio playback, and voice assistant behavior.

## Boot sequence
1. systemd starts bluetooth service
2. systemd runs Bluetooth auto connect for the preferred device
3. systemd starts musicbuddy service
4. musicbuddy initializes display, audio, and power
5. musicbuddy starts wake word loop

## Voice pipeline
1. Porcupine detects wake word
2. Record short audio until silence or timeout
3. Whisper converts audio to text
4. Claude parses intent into a small JSON action
5. Tool layer runs the action
6. gTTS speaks confirmations and responses

## Music pipeline
1. ytmusicapi search resolves a videoId
2. ytmusicapi watch playlist builds a queue
3. radio mode uses watch playlist with radio enabled
4. playback module plays audio for the current item
5. UI updates track title, artist, progress, battery

## Bluetooth layer
1. Pair and trust devices once
2. Auto connect at boot to the preferred device
3. If device not available, fall back to Whisplay audio codec
4. UI shows which output is active

## Power layer
1. PiSugar server provides battery percent and charging status
2. Low battery mode begins at 10 percent
3. Shutdown requires confirmation by voice or button
4. Power menu can be opened from the custom button

## Album art
Album art is optional. If enabled, keep it small and cached.
Prefer a small thumbnail and update only on track change.
