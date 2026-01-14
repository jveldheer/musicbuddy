# Troubleshooting

## Rule
Debug one layer at a time.

## Bluetooth not connecting at boot
1. Confirm device is paired and trusted
2. Confirm bluetooth service is running
3. Run scripts/bt_autoconnect.sh manually
4. Check logs for the auto connect unit

## No audio
1. Check aplay device list
2. Check Bluetooth connection and active profile
3. Try fallback to Whisplay audio device

## Wake word not triggering
1. Confirm PORCUPINE_KEY exists
2. Confirm mic input device is present
3. Run a wake word test mode

## Battery percent missing
1. Confirm PiSugar service is running
2. Run i2cdetect and confirm addresses
3. Check PiSugar logs

## Shutdown does nothing
1. Confirm shutdown intent is recognized
2. Confirm power menu opens
3. Confirm systemd has permission to shutdown
