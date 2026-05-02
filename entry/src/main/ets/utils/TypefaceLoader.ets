import { drawing } from '@kit.ArkGraphics2D';

export interface TypefaceSnapshot {
  familyName: string;
  weight: number;
  width: number;
  typeface: drawing.Typeface;
}

export class TypefaceLoader {
  private base: drawing.Typeface;

  constructor() {
    this.base = new drawing.Typeface();
  }

  buildVariant(weight: number, width: number): TypefaceSnapshot {
    let out: drawing.Typeface = this.base;
    try {
      const args: drawing.TypefaceArguments = new drawing.TypefaceArguments();
      args.addVariation('wght', weight);
      args.addVariation('wdth', width);
      out = this.base.makeFromCurrent(args);
    } catch (e) {
    }

    return {
      familyName: out.getFamilyName(),
      weight,
      width,
      typeface: out
    };
  }
}
