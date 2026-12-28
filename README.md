# Hold Fast

An American traditional tattoo watch face for Wear OS. A dagger points to the hour, a nail to the minute and a tattoo needle to the second. All three run through a rose.

<img src="watchface/src/main/res/drawable-nodpi/preview.png" width="240" alt="A dagger, a nail and a thin red needle running through a red rose on a cream paper dial">

- Three papers: Flash paper, Shellac and Midnight
- Three ink schemes: Full colour, Black and red, and Black
- Four complication slots at the top, right, bottom and left, all empty until you fill them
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

Each file in `art/` is a normal full-colour drawing. The render script splits it into one layer per ink, so stick to these colours:

| Ink | Colour |
| --- | --- |
| Bare paper | `#F3E6C4` |
| Yellow | `#F4C21C` |
| Red | `#D5341F` |
| Green | `#1E7044` |
| Shading | `#14203C` |
| Line | `#14110F` |

1. Edit the SVG and keep its canvas size.
2. Run `mise exec -- scripts/render-art.sh`.
3. Run `mise exec -- scripts/install.sh`.

Paper and ink options, layout and animation live in `watchface/src/main/res/raw/watchface.xml`.

## References

The drawings are original. Their construction follows Cap Coleman's 1936 flash at [The Mariners' Museum](https://www.marinersmuseum.org/2020/10/tattooinga-dead-art/) and an early [flash book at the Smithsonian](https://www.si.edu/object/tattoo-flash:saam_1998.84.50D).

## Licence

Code is under the [MIT licence](LICENSE). The artwork in `art/`, and the images rendered from it, are under [CC BY 4.0](art/LICENSE).
