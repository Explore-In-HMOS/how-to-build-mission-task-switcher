> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS Index](https://github.com/Explore-In-HMOS/hmos-index).
>
> **Catalog:** See this project with related samples on the [catalog website](https://explore-in-hmos.github.io/projects/how-to-build-mission-task-switcher/), or [browse all samples](https://explore-in-hmos.github.io/). New here? Read the [introduction article](https://medium.com/huawei-developers/600-open-source-samples-for-building-harmonyos-apps-24bbb370caf6).

# How To Build Mission Task Switcher

This project is a wearable watch application built for **HarmonyOS** wearable devices, developed using **ArkTS**. It acts as a compact typography and color-space tuning bench — a single scrollable screen that exercises font variation axes, glyph outline rendering, inline image error handling, and wide-gamut color-space management together as one believable wearable workflow.

# Preview

<div>
<img src="./screenshots/1.png" width="25%"/>
<img src="./screenshots/2.png" width="25%"/>
<img src="./screenshots/3.png" width="25%"/>
</div>

# Use Cases

The following are the application's featured use cases:

1. The user can see the loaded typeface family name and tune its weight (300–900) and width (75–125) axes via sliders
2. The user can tap the glyph canvas to cycle through sample characters and see each character's outline path redrawn live
3. The user can see a composed text line with a measured glyph count and an inline image fallback that activates when the image source fails to load
4. The user can toggle between sRGB, DCI-P3, and Adobe RGB color spaces and see the swatch update accordingly

# Tech Stack

- **Languages**: ArkTS
- **Frameworks**: HarmonyOS SDK 6.0.2(22), compatible with 6.0.0(20)
- **Tools**: DevEco Studio 6.x
- **Libraries**: @kit.ArkGraphics2D, @ohos.graphics.text, @ohos.graphics.colorSpaceManager, @ohos.graphics.sendableColorSpaceManager

# Directory Structure

The project structure is as follows:

   ```
entry/src/main/ets/
|---model
|---|---BenchState
|---util
|---|---ColorSpaces
|---|---GlyphPathBuilder
|---|---TypefaceLoader
|---view
|---|---ColorSpaceBench
|---|---GlyphPathPreview
|---|---TextLineComposer
|---|---TypefaceLab
|---pages
|---|---Index
|---entryability
|---|---EntryAbility
|---entrybackupability
|---|---EntryBackupAbility
   ```

# Constraints and Restrictions

## Supported Devices

- Huawei Watch 5

## Device Capability Notes

`colorSpaceManager` and `sendableColorSpaceManager` require `SystemCapability.Graphic.Graphic2D.ColorManager.Core`, which is not guaranteed on all wearable images. Both calls are guarded by `canIUse()` at runtime and wrapped in try-catch so the bench continues to function on devices that lack wide-gamut display support.

# License

Typeface Color Bench is distributed under the terms of the MIT License.
See the [LICENSE](./LICENSE) for more information.