import { BenchState } from '../model/BenchState';
import { TypefaceLoader } from '../utils/TypefaceLoader';

@ComponentV2
export struct TypefaceLab {
  @Param state: BenchState = new BenchState();
  private loader: TypefaceLoader = new TypefaceLoader();

  aboutToAppear(): void {
    this.refresh();
  }

  private refresh(): void {
    const snap = this.loader.buildVariant(this.state.weight, this.state.width);
    this.state.familyName = snap.familyName;
  }

  build() {
    Column({ space: 6 }) {
      Row() {
        Text('Typeface')
          .fontSize(11)
          .fontColor('#9AA0A6')
        Blank()
        Text(this.state.familyName)
          .fontSize(11)
          .fontColor('#FFFFFF')
          .maxLines(1)
          .textOverflow({ overflow: TextOverflow.Ellipsis })
      }
      .width('100%')

      Text('Aa')
        .fontSize(28)
        .fontWeight(this.state.weight)
        .fontColor('#FFFFFF')

      Row() {
        Text(`w ${this.state.weight}`)
          .fontSize(10)
          .fontColor('#9AA0A6')
          .width(44)
        Slider({
          value: this.state.weight,
          min: 300,
          max: 900,
          step: 50,
          style: SliderStyle.OutSet
        })
          .layoutWeight(1)
          .onChange((v: number) => {
            this.state.weight = Math.round(v);
            this.refresh();
          })
      }
      .width('100%')

      Row() {
        Text(`x ${this.state.width}`)
          .fontSize(10)
          .fontColor('#9AA0A6')
          .width(44)
        Slider({
          value: this.state.width,
          min: 75,
          max: 125,
          step: 5,
          style: SliderStyle.OutSet
        })
          .layoutWeight(1)
          .onChange((v: number) => {
            this.state.width = Math.round(v);
            this.refresh();
          })
      }
      .width('100%')
    }
    .padding(10)
    .width('100%')
    .backgroundColor('#111318')
    .borderRadius(14)
  }
}
