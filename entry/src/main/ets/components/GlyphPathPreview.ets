import { drawing } from '@kit.ArkGraphics2D';
import { BenchState } from '../model/BenchState';
import { TypefaceLoader } from '../utils/TypefaceLoader';
import { GlyphPathBuilder } from '../utils/GlyphPathBuilder';

@ComponentV2
export struct GlyphPathPreview {
  @Param state: BenchState = new BenchState();
  private loader: TypefaceLoader = new TypefaceLoader();
  private ctx: DrawingRenderingContext = new DrawingRenderingContext();

  @Monitor('state.weight', 'state.width', 'state.sampleGlyph')
  private onBenchStateChanged(): void {
    this.repaint();
  }

  private repaint(): void {
    const snap = this.loader.buildVariant(this.state.weight, this.state.width);
    const builder = new GlyphPathBuilder(snap.typeface, 96);
    const result = builder.buildFor(this.state.sampleGlyph);
    this.state.glyphPathSummary = result.summary;

    const canvas: drawing.Canvas = this.ctx.canvas;
    if (!canvas) {
      return;
    }
    canvas.save();
    const bg = new drawing.Path();
    bg.moveTo(0, 0);
    bg.lineTo(120, 0);
    bg.lineTo(120, 120);
    bg.lineTo(0, 120);
    bg.close();
    const brush = new drawing.Brush();
    brush.setColor({ alpha: 255, red: 17, green: 19, blue: 24 });
    canvas.attachBrush(brush);
    canvas.drawPath(bg);
    canvas.detachBrush();

    if (result.path) {
      const pen = new drawing.Pen();
      pen.setColor({ alpha: 255, red: 255, green: 255, blue: 255 });
      pen.setStrokeWidth(2);
      pen.setAntiAlias(true);
      canvas.attachPen(pen);
      canvas.translate(20, 96);
      canvas.drawPath(result.path);
      canvas.detachPen();
    }

    canvas.restore();
  }

  build() {
    Column({ space: 6 }) {
      Row() {
        Text('Glyph path')
          .fontSize(11)
          .fontColor('#9AA0A6')
        Blank()
        Text(this.state.glyphPathSummary)
          .fontSize(10)
          .fontColor('#FFFFFF')
          .maxLines(1)
      }
      .width('100%')

      Canvas(this.ctx)
        .width(120)
        .height(120)
        .backgroundColor('#111318')
        .borderRadius(10)
        .onReady(() => this.repaint())
        .onClick(() => {
          this.state.cycleGlyph();
        })

      Text(`sample · ${this.state.sampleGlyph}`)
        .fontSize(10)
        .fontColor('#9AA0A6')
    }
    .padding(10)
    .width('100%')
    .backgroundColor('#111318')
    .borderRadius(14)
  }
}
