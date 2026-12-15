# Fixit brand assets (logo direction C2)

Source of the app's launcher icons, splash mark and wordmark. Everything here is
generated from one geometry, measured off the approved C2 sheet, so a change
made here is a change to the whole set.

## The mark

A roof with a short side: one slope runs long, the other stops short, and a
rounded capsule post stands under the peak. The two slopes are deliberately
different weights (the long slope is the heavier one) and the eaves are cut at
an angle, which is what keeps it reading as a roof rather than an arrow.

Geometry lives in `fixit-mark.svg` on a 1000 x 710.1 grid:

| feature | value |
| --- | --- |
| left slope | 42.9° from vertical, 56.1 units thick |
| right slope | 35.6° from vertical, 69.0 units thick |
| corner fillets | 13.5 units (1.35% of the mark width) |
| post | 210.3 x 261.3 units, radius 105.2, centred on the peak |

## Colour

| role | value |
| --- | --- |
| brand blue (flat mark) | `#045EA7` |
| one colour / wordmark text | `#0B1220` |
| reversed ground | `#062C4A` |
| app-icon gradient | `#032D58` → `#0887DC`, 135° (top-left to bottom-right) |

`#045EA7` is the same value as `FixitColors.brand` in the app theme.

## How the app uses it

- **Android launcher, legacy (API 23-25):** `res/mipmap-*/ic_launcher.png`,
  48 to 192px, rounded tile with transparent corners.
- **Android launcher, adaptive (API 26+):** `res/drawable/ic_launcher_foreground.xml`
  (mark 31.5dp wide inside the 66dp safe zone of the 108dp canvas) over
  `res/drawable/ic_launcher_background.xml` (the gradient).
- **iOS:** `AppIcon.appiconset`, 20 to 1024px, full-bleed and opaque so iOS can
  apply its own mask.
- **Splash:** `res/drawable/ic_splash_mark.xml` on the white launch background,
  the same mark in `LaunchImage.imageset`, and `assets/img/large_logo.png` for
  the Flutter splash screen.

## The icon mark is 43.75% of the tile

That is the proportion on the approved sheet. The mark is centred at 49.8% /
53.5% of the tile, so the post's weight sits just below the optical centre.

## Small sizes

Below a 32px tile the standard cut closes up, so the 16px favicon and the 24dp
status-bar glyph use a small cut: strokes +18%, post +16%, mark at 66% of the
tile. Everything 32px and up uses the master geometry.

## Wordmark

`fixit-wordmark.svg` sets "Fixit" in Roboto Bold, outlined to paths, tracked
-1.33% to match the sheet, with the mark at 1.32x the cap height and a 0.82 cap
gap.
