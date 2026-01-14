# Bring up

## Goal
Get OS, Whisplay, PiSugar, Bluetooth auto connect, and systemd app boot working.

## OS
Use Raspberry Pi OS Legacy 32 bit full image.

## First boot
Enable SSH
Configure WiFi
Set hostname musicbuddy
Create user

## Enable interfaces
Enable I2C
Enable SPI
Reboot

## Install base packages
git
i2c-tools
wget
python3
python3-venv

## Whisplay
Clone Whisplay repo
Run driver install script
Reboot
Verify aplay shows the sound device
Run Whisplay example test

## PiSugar
Install PiSugar power manager
Enable and start its service
Verify battery read

## Bluetooth
Pair and trust headphones and speaker
Verify manual connect works
Enable the Bluetooth auto connect systemd oneshot

## App
Create a systemd service musicbuddy.service
Enable it
Reboot
Confirm the UI appears and audio output is correct
