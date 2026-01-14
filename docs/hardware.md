# Hardware

## Target hardware
1. Raspberry Pi Zero 2 W
2. Whisplay HAT
3. PiSugar 3

## Whisplay
Display uses SPI.
Audio uses a codec that appears as a system audio device after driver install.

## PiSugar 3
Provides battery and RTC and a custom button.
Power manager exposes a unix socket and TCP API.

## Expected checks
1. Audio device list shows the Whisplay sound device
2. I2C scan shows PiSugar addresses
3. PiSugar service is active
4. Bluetooth service is active
