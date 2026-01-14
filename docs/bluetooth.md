# Bluetooth

## Goal
Auto connect to the preferred headphones or speaker at boot.

## One time pairing flow
1. Start bluetoothctl
2. Enable agent and default agent
3. Scan on
4. Pair the device
5. Trust the device
6. Connect once to verify

## Boot time auto connect
A systemd oneshot runs after bluetooth is up.
It attempts connect to the preferred device first.
If it fails, it attempts the other device.
If both fail, it exits without blocking boot.

## Profiles
Default profile is a2dp-sink.

## Device selection
BT_DEFAULT_DEVICE chooses which MAC to prefer at boot.
