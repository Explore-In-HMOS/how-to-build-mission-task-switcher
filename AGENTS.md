# How To Build Mission Task Switcher

HarmonyOS smart watch codelab that, despite the repo name, is a typography and color-space bench ("Typeface Color Bench"): one scrolling screen with four cards. Typeface shows the default family name and tunes the `wght` (300 to 900) and `wdth` (75 to 125) variation axes with sliders; Glyph path draws the outline of a sample character (`A`, `g`, `@`, `7`, `あ`, tap to cycle) with `Font.createPathForGlyph`; Line composes a line with `@ohos.graphics.text` `LineTypeset`, counts its glyphs and shows a fallback span when an `ImageSpan` fails to load; Color space creates sRGB, DCI-P3 or Adobe RGB `colorSpaceManager` and `sendableColorSpaceManager` objects and shows a swatch. Part of the [Explore-In-HMOS sample catalog](https://github.com/Explore-In-HMOS/hmos-index).

## Project

| | |
|---|---|
| Platform | Smart wearable (HarmonyOS watch), `deviceTypes: ["wearable"]` |
| Language | ArkTS with ArkUI, Stage model, single page (`pages/Index`), state management V2 (`@ComponentV2`, `@ObservedV2`/`@Trace`, `@Param`, `@Local`, `@Monitor`) |
| SDK | Target HarmonyOS 6.0.2(22), compatible 6.0.0(20) (`build-profile.json5`) |
| Kits | ArkGraphics 2D (`drawing`), `@ohos.graphics.text`, `@ohos.graphics.colorSpaceManager`, `@ohos.graphics.sendableColorSpaceManager` |
| Permissions | None |
| SysCaps | `entry/src/main/syscap.json` adds `SystemCapability.Graphic.Graphic2D.ColorManager.Core`; the code also checks it with `canIUse` |
| Bundle | `com.hmosdemos.wearable.how_to_build_mission_task_switcher_on_watch` |
| Tested on | Huawei Watch 5 |

## Layout

| Path | Role |
|---|---|
| `entry/src/main/ets/pages/Index.ets` | `@Entry`; owns one `BenchState` and passes it to the four cards |
| `entry/src/main/ets/model/BenchState.ets` | Shared observed state, glyph and copy cycles |
| `entry/src/main/ets/components/TypefaceLab.ets` | Weight and width sliders, family name |
| `entry/src/main/ets/components/GlyphPathPreview.ets` | `Canvas` with `DrawingRenderingContext`; repaints on `@Monitor` of weight, width, glyph |
| `entry/src/main/ets/components/TextLineComposer.ets` | `ParagraphBuilder.buildLineTypeset`, `ImageSpan` with `onError` fallback (`file:///missing_icon.png` is missing on purpose) |
| `entry/src/main/ets/components/ColorSpaceBench.ets` | Color space pills and swatch |
| `entry/src/main/ets/utils/` | `TypefaceLoader` (`makeFromCurrent` with `TypefaceArguments`), `GlyphPathBuilder`, `ColorSpaces` (`createBundle`, `swatchColorFor`) |

## Gotchas

- The color space objects are created only to show they can be; they are not applied to the window or the swatch, whose colors are fixed hex values.
- `GlyphPathPreview.repaint()` draws into `ctx.canvas` but never calls `ctx.invalidate()`, so later repaints may not reach the screen.
- Errors in typeface variation and color space creation are swallowed (empty `catch`), which keeps the bench running on watches without variable fonts or color management.
- `@ohos/hypium` is listed under `dependencies` in `entry/oh-package.json5`; it is only needed for tests.

## Build and run

1. Open the repository root in DevEco Studio 6.0.2 or later (SDK API 22); the first sync runs `ohpm install`.
2. Signing: `signingConfigs` in `build-profile.json5` is empty on purpose. Use File > Project Structure > Signing Configs > Automatically generate signature.
3. Build: Build > Build Hap(s), or `hvigorw assembleHap --mode module -p product=default`.
4. Run on a watch or the emulator. Device setup: [Run on a Smart Wearable](https://github.com/Explore-In-HMOS/hmos-index/blob/main/docs/GETTING_STARTED.md#5-run-on-a-smart-wearable).

## Conventions

- Write "HarmonyOS", never "HarmonyOS NEXT" or "Harmony OS", in code, strings and docs.
- The first line of `README.md` is the catalog index note; keep it first. README titles use "How To ..." with every word capitalized.
- Keep `BenchState` as the single source of truth; cards read and write it through `@Param`.
- Never commit signing material (`*.p12`, `*.cer`, `*.p7b`).
- License: MIT, `Copyright (c) <year> Explore-In-HMOS`.
