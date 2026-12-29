# Hold Fast

An American traditional tattoo watch face for Wear OS. A dagger points to the hour, a nail to the minute and a tattoo needle to the second.

<img src="watchface/src/main/res/drawable-nodpi/preview.png" width="240" alt="A dagger with a red-tipped blade, an iron nail and a steel tattoo needle on a tea-stained paper dial">

- Three papers: Flash paper, Shellac and Midnight
- Three ink schemes: Full colour, Black and red, and Black
- Four complication slots at the top, right, bottom and left, all empty until you fill them
- Ten weather drawings, which replace the usual icon in any slot showing the current temperature
- A ribbon in the bottom slot, which also adds the weekday to a date
- An optional second hand
- An optional rose behind the hands, off by default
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
| Bare paper | `#F0E2C6` |
| Steel | `#8F9484` |
| Gold | `#DB9E35` |
| Red | `#CC2A14` |
| Green | `#5B8238` |
| Shading | `#221E1B` |
| Line | `#14110F` |

Only the shading colour can fade. Give its gradient stops a `stop-opacity`.

1. Edit the SVG and keep its canvas size.
2. Run `mise exec -- scripts/render-art.sh`.
3. Run `mise exec -- scripts/install.sh`.

Paper and ink options, layout and animation live in `watchface/src/main/res/raw/watchface.xml`.

## References

The drawings are original. Their style draws on contemporary American traditional flash by [J.A. Watkins](https://store.mindzai.net/products/ja-watkins-daggers), [Sara Antoinette Martin](https://www.skelecore.com/print-shop/p/stabby-daggers-flash-print) and [Paul Dobleman](https://www.tattoolife.com/a-chat-with-paul-dobleman-about-his-new-book-my-traditional-vision/).

## Licence

Code is under the [MIT licence](LICENSE). The artwork in `art/`, and the images rendered from it, are under [CC BY 4.0](art/LICENSE). The lettering is [Grenze Gotisch](https://github.com/Omnibus-Type/Grenze-Gotisch), fixed at one weight with full-height numbers, under the [SIL Open Font License](licenses/grenze-gotisch.txt).
