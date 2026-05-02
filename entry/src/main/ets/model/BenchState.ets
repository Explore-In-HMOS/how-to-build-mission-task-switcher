export type BenchColorSpace = 'SRGB' | 'DCI_P3' | 'ADOBE_RGB_1998';

@ObservedV2
export class BenchState {
  // Section A — TypefaceLab
  @Trace familyName: string = 'HarmonyOS Sans';
  @Trace weight: number = 500;
  @Trace width: number = 100;

  // Section B — GlyphPathPreview
  @Trace sampleGlyph: string = 'A';
  @Trace glyphPathSummary: string = '—';

  // Section C — TextLineComposer
  @Trace copy: string = 'Tap to tune';
  @Trace imageSpanErrored: boolean = false;

  // Section D — ColorSpaceBench
  @Trace colorSpaceName: BenchColorSpace = 'SRGB';
  @Trace sendableColorSpaceName: string = '—';

  cycleGlyph(): void {
    const pool = ['A', 'g', '@', '7', 'あ'];
    const idx = pool.indexOf(this.sampleGlyph);
    this.sampleGlyph = pool[(idx + 1) % pool.length];
  }

  cycleCopy(): void {
    const pool = ['Tap to tune', 'Read me small', 'Glyph bench', 'Wear well'];
    const idx = pool.indexOf(this.copy);
    this.copy = pool[(idx + 1) % pool.length];
  }
}
