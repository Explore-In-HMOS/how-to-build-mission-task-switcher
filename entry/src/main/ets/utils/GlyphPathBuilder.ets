import { drawing } from '@kit.ArkGraphics2D';

export interface GlyphPathResult {
  path: drawing.Path | null;
  summary: string;
}

export class GlyphPathBuilder {
  private font: drawing.Font;

  constructor(typeface: drawing.Typeface, sizePx: number) {
    this.font = new drawing.Font();
    this.font.setTypeface(typeface);
    this.font.setSize(sizePx);
  }

  buildFor(ch: string): GlyphPathResult {
    try {
      const glyphs: Array<number> = this.font.textToGlyphs(ch);
      const glyphId: number = (glyphs.length > 0 ? glyphs[0] : ch.charCodeAt(0)) as number;
      const path: drawing.Path = this.font.createPathForGlyph(glyphId);
      const summary: string = `id ${glyphId} · '${ch}'`;
      return { path, summary };
    } catch (e) {
      return { path: null, summary: 'glyph path unavailable' };
    }
  }
}
