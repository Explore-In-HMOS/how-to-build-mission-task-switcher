import { BenchState } from '../model/BenchState';
import { TypefaceLab } from '../components/TypefaceLab';
import { GlyphPathPreview } from '../components/GlyphPathPreview';
import { TextLineComposer } from '../components/TextLineComposer';
import { ColorSpaceBench } from '../components/ColorSpaceBench';

@Entry
@ComponentV2
struct Index {
  @Local state: BenchState = new BenchState();

  build() {
    Scroll() {
      Column({ space: 10 }) {
        Blank()
          .height(18)

        Text('Typeface Color Bench')
          .fontSize(11)
          .fontWeight(FontWeight.Bold)
          .fontColor('#FFFFFF')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('78%')
          .textAlign(TextAlign.Center)
          .margin({ bottom: 4 })

        TypefaceLab({ state: this.state })
        GlyphPathPreview({ state: this.state })
        TextLineComposer({ state: this.state })
        ColorSpaceBench({ state: this.state })

        Text(`${this.state.familyName} · ${this.state.colorSpaceName}`)
          .fontSize(9)
          .fontColor('#5F6368')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
          .width('76%')
          .textAlign(TextAlign.Center)
          .margin({ top: 4, bottom: 8 })

        Blank()
          .height(20)
      }
      .width('84%')
      .padding({ left: 2, right: 2 })
    }
    .width('100%')
    .height('100%')
    .backgroundColor('#000000')
    .scrollBar(BarState.Off)
    .edgeEffect(EdgeEffect.Spring)
  }
}
