import text from '@ohos.graphics.text';
import { BenchState } from '../model/BenchState';

@ComponentV2
export struct TextLineComposer {
  @Param state: BenchState = new BenchState();
  @Local measuredWidth: number = 0;

  aboutToAppear(): void {
    this.remeasure();
  }

  private remeasure(): void {
    try {
      const ts: text.TextStyle = { fontSize: 14 };
      const ps: text.ParagraphStyle = { textStyle: ts };
      const fc: text.FontCollection = new text.FontCollection();
      const builder: text.ParagraphBuilder = new text.ParagraphBuilder(ps, fc);
      builder.addText(this.state.copy);
      const lineTypeset: text.LineTypeset = builder.buildLineTypeset();
      const charCount: number = lineTypeset.getLineBreak(0, 200);
      const count: number = charCount > 0 ? charCount : this.state.copy.length;
      const line: text.TextLine = lineTypeset.createLine(0, count);
      this.measuredWidth = line.getGlyphCount();
    } catch (e) {
      this.measuredWidth = this.state.copy.length;
    }
  }

  build() {
    Column({ space: 6 }) {
      Row() {
        Text('Line')
          .fontSize(11)
          .fontColor('#9AA0A6')
        Blank()
        Text(`${this.measuredWidth} glyphs`)
          .fontSize(10)
          .fontColor('#9AA0A6')
      }
      .width('100%')

      Text() {
        if (!this.state.imageSpanErrored) {
          ImageSpan('file:///missing_icon.png')
            .width(14)
            .height(14)
            .verticalAlign(ImageSpanAlignment.CENTER)
            .onError(() => {
              this.state.imageSpanErrored = true;
            })
        } else {
          Span('◆ ')
            .fontSize(12)
            .fontColor('#FFD666')
        }
        Span(` ${this.state.copy}`)
          .fontSize(14)
          .fontColor('#FFFFFF')
      }
      .width('100%')
      .maxLines(1)
      .textOverflow({ overflow: TextOverflow.Ellipsis })
      .onClick(() => {
        this.state.cycleCopy();
        this.remeasure();
      })

      Text(this.state.imageSpanErrored ? 'fallback active' : 'loading badge…')
        .fontSize(10)
        .fontColor('#9AA0A6')
    }
    .padding(10)
    .width('100%')
    .backgroundColor('#111318')
    .borderRadius(14)
  }
}
