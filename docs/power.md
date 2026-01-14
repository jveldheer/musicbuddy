# Power

## Goals
1. Low battery mode begins at 10 percent
2. Shutdown requires confirmation
3. Power button behavior triggers a graceful flow

## Low battery mode at 10 percent
When battery percent is at or below LOW_BATTERY_THRESHOLD:
1. Reduce screen refresh and brightness
2. Prefer short voice responses
3. Avoid heavy album art work
4. Show low battery banner

## Shutdown flow
Shutdown can be requested by voice or by button.

Voice
User says shutdown.
Assistant asks for confirmation.
User says yes or presses Whisplay button.

Button
PiSugar custom long press opens Power menu.
UI shows Shutdown and Cancel.
Whisplay button selects.

## Notes
PiSugar safe shutdown should still be configured to protect the filesystem.
App level low battery mode begins at 10 percent.
