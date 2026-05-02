import { BenchState, BenchColorSpace } from '../model/BenchState';
import { createBundle, swatchColorFor } from '../utils/ColorSpaces';

@ComponentV2
export struct ColorSpaceBench {
  @Param state: BenchState = new BenchState();

  aboutToAppear(): void {
    this.apply(this.state.colorSpaceName);
  }

  private apply(name: BenchColorSpace): void {
    const bundle = createBundle(name);
    this.state.colorSpaceName = name;
    this.state.sendableColorSpaceName = bundle.sendableLabel;
  }

  @Builder
  private pill(label: string, value: BenchColorSpace) {
    Text(label)
      .fontSize(10)
      .fontColor(this.state.colorSpaceName === value ? '#111318' : '#FFFFFF')
      .backgroundColor(this.state.colorSpaceName === value ? '#FFFFFF' : '#1E232B')
      .padding({ left: 8, right: 8, top: 4, bottom: 4 })
      .borderRadius(10)
      .onClick(() => this.apply(value))
  }

  build() {
    Column({ space: 6 }) {
      Row() {
        Text('Color space')
          .fontSize(11)
          .fontColor('#9AA0A6')
        Blank()
        Text(this.state.sendableColorSpaceName)
          .fontSize(9)
          .fontColor('#9AA0A6')
          .maxLines(1)
      }
      .width('100%')

      Row({ space: 4 }) {
        this.pill('sRGB', 'SRGB')
        this.pill('P3', 'DCI_P3')
        this.pill('Adobe', 'ADOBE_RGB_1998')
      }
      .width('100%')

      Row()
        .width('100%')
        .height(26)
        .backgroundColor(swatchColorFor(this.state.colorSpaceName))
        .borderRadius(8)
    }
    .padding(10)
    .width('100%')
    .backgroundColor('#111318')
    .borderRadius(14)
  }
}
