# Hold Fast

An American traditional tattoo watch face for Wear OS. A dagger points to the hour, a nail to the minute and a tattoo needle to the second.

<img src="watchface/src/main/res/drawable-nodpi/preview.png" width="240" alt="A red dagger, an iron nail and a thin red needle on an aged paper dial">

- Four palettes: Classic, Everyday, Midnight and Sailor
- Four complication slots, all empty until you fill them
- An optional second hand
- An always-on mode that keeps only the linework

It needs Wear OS 6 or newer and is designed for the Pixel Watch 2.

## Install

You need [mise](https://mise.jdx.dev), `adb` and the Android SDK with platform 36. Set `ANDROID_HOME` to the SDK's location.

1. On the watch, turn on developer options and wireless debugging.
2. Pair with `adb pair <ip>:<pairing-port>`.
3. Connect with `adb connect <ip>:<port>`.
4. Run `mise install`.
5. Run `mise exec -- scripts/install.sh`.

## Change the artwork

Each file in `art/` holds one hand or the dial, split into named layers. Layers are white because the watch face tints them.

1. Edit the SVG and keep the layer names and canvas size.
2. Run `mise exec -- scripts/render-art.sh`.
3. Run `mise exec -- scripts/install.sh`.

Colours, layout and animation live in `watchface/src/main/res/raw/watchface.xml`.

## Licence

Code is under the [MIT licence](LICENSE). The artwork in `art/`, and the images rendered from it, are under [CC BY 4.0](art/LICENSE).
