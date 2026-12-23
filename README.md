# Woybangun

Woybangun is an iPhone alarm that wakes you slowly, with sound and light. "Woy, bangun!" is roughly how you'd yell "hey, wake up!" in Indonesian.

<p>
  <img src="docs/woybangun-1.webp" alt="Choosing a wake-up time, with two suggested times and buttons for the light" width="260">
  <img src="docs/woybangun-2.webp" alt="Night sounds playing until the morning sounds start, an hour before the alarm" width="260">
</p>

I made it in two weeks at the Apple Developer Academy.

## What it does

- Plays night sounds while you sleep.
- Changes to morning sounds in the last hour before your alarm, and slowly brightens an LED strip over Bluetooth.
- Rings a normal iPhone alarm at the time you chose. The alarm stays on if you end the sounds early.
- Suggests wake-up times based on sleep cycles of 90 minutes.
- Shows the night's progress on the Lock Screen and in the Dynamic Island.

## My part

I worked alone on the idea, the research and the design. AI wrote the code, for both the app and the light.

## Made with

Swift, SwiftUI, AlarmKit, ActivityKit and Core Bluetooth. The light runs on an ESP32-C6 board with Arduino code.

## Run it

Open `woybangun.xcodeproj` in Xcode and run it on an iPhone with iOS 26.5 or later. The app works without the light.

To build the light, connect an addressable LED strip to an ESP32-C6. Install `arduino-cli` with the ESP32 boards and the Adafruit NeoPixel library, then:

```bash
cd firmware
cp woybangun_light/config.h.example woybangun_light/config.h
./flash.sh woybangun_light
```

Set your pin and number of LEDs in `config.h` before you run the last line.

## Known limits

- The app has to stay open in the background. If you close it, the sounds and the light stop, but the alarm still rings.
- The iOS Simulator can't test the alarm or the light.
