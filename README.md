# Hold Fast

An American traditional tattoo watch face for Wear OS. A dagger points to the hour, a nail to the minute and a tattoo needle to the second.

<img src="docs/flash.png" width="320" alt="The watch face at 10:08 on tea-stained paper, with a dagger, a nail and a needle for hands, a partly cloudy drawing at the top and a ribbon reading Mon 28 at the bottom">

It needs Wear OS 6 or newer and is designed for the Pixel Watch 2.

## The hands

| <img src="art/dagger.svg" width="80" alt="A dagger with a red-tipped blade, a gold guard and a green wrapped grip"> | <img src="art/nail.svg" width="42" alt="A square iron nail with a gold head"> | <img src="art/needle.svg" width="24" alt="A slim steel tattoo needle with a gold collar and a red tip"> | <img src="art/star.svg" width="56" alt="A red and black nautical star"> |
| :---: | :---: | :---: | :---: |
| **Dagger**<br>Hour | **Nail**<br>Minute | **Needle**<br>Second | **Nautical star**<br>12 o’clock |

The dagger sits on top, then the nail, then the needle. The needle ticks once a second, and you can turn it off.

## Papers and inks

Pick a paper and an ink separately, for nine combinations.

| Flash paper | Shellac | Midnight |
| :---: | :---: | :---: |
| <img src="docs/flash.png" width="220" alt="The face on cream paper with a tea-stained edge"> | <img src="docs/shellac.png" width="220" alt="The face on amber paper"> | <img src="docs/midnight.png" width="220" alt="The face on black, with pale outlines around each drawing"> |

| Full colour | Black and red | Black |
| :---: | :---: | :---: |
| <img src="docs/flash.png" width="220" alt="Red, gold, green and steel inks"> | <img src="docs/black-and-red.png" width="220" alt="Grey shading with red accents"> | <img src="docs/black.png" width="220" alt="Grey shading only"> |

## Complications

There are four slots, at the top, right, bottom and left. All are empty until you fill them.

<img src="docs/slots.png" width="320" alt="All four slots in use: rain and 12 degrees at the top, steps on the right, the date on a ribbon at the bottom and battery on the left">

### Weather

Put the current temperature in any slot and its icon becomes one of ten drawings.

| <img src="art/weather_sun.svg" width="72" alt="A sun with alternating gold and red rays"> | <img src="art/weather_moon.svg" width="72" alt="A gold crescent moon and a small red star"> | <img src="art/weather_sun_cloud.svg" width="72" alt="A sun behind a cloud"> | <img src="art/weather_moon_cloud.svg" width="72" alt="A crescent moon behind a cloud"> | <img src="art/weather_cloud.svg" width="72" alt="A shaded cloud"> |
| :---: | :---: | :---: | :---: | :---: |
| Clear day | Clear night | Partly cloudy day | Partly cloudy night | Cloudy |

| <img src="art/weather_rain.svg" width="72" alt="A cloud with three red drops"> | <img src="art/weather_storm.svg" width="72" alt="A cloud with a red lightning bolt"> | <img src="art/weather_snow.svg" width="72" alt="A cloud with three snowflakes"> | <img src="art/weather_fog.svg" width="72" alt="A cloud above two wavy lines"> | <img src="art/weather_wind.svg" width="72" alt="Three curling gusts of wind"> |
| :---: | :---: | :---: | :---: | :---: |
| Rain | Thunderstorm | Snow and sleet | Fog and mist | Windy |

The slot can't see which app filled it, so any text ending in a degree sign counts as weather. If the watch has no weather data, you get the app's own icon.

### Ribbon

<img src="art/ribbon.svg" width="190" alt="A curled paper ribbon with red ends">

The bottom slot writes its text on a ribbon. If you give it the day of the month, it adds the weekday, as in “Mon 28”. Weather keeps its drawing instead.

## Always-on

Only the linework stays lit, which keeps most of the screen black. When you raise your wrist, the lines come first, then the shading and colour fill in.

| Always-on | Going to sleep and waking |
| :---: | :---: |
| <img src="docs/always-on.png" width="220" alt="Pale outlines of the dagger, nail and star on black"> | <img src="docs/wake.webp" width="220" alt="An animation of the face fading to its outlines, then filling back in with colour"> |

## Install

You need [mise](https://mise.jdx.dev), `adb` and the Android SDK with platform 36. Set `ANDROID_HOME` to the SDK's location.

1. On the watch, turn on developer options and wireless debugging.
2. Pair with `adb pair <ip>:<pairing-port>`.
3. Connect with `adb connect <ip>:<port>`.
4. Run `mise install`.
5. Run `mise exec -- scripts/install.sh`.

## Customise

1. Press and hold the watch face.
2. Tap the edit button.
3. Swipe between the paper, ink, second hand and complication settings.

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
