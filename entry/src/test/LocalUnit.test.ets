import { describe, it, expect } from '@ohos/hypium';
import { BenchState } from '../main/ets/model/BenchState';

export default function localUnitTest() {
  describe('BenchStateLocalUnitTest', () => {
    it('starts with the documented defaults', 0, () => {
      const state = new BenchState();

      expect(state.familyName).assertEqual('HarmonyOS Sans');
      expect(state.weight).assertEqual(500);
      expect(state.width).assertEqual(100);
      expect(state.sampleGlyph).assertEqual('A');
      expect(state.glyphPathSummary).assertEqual('—');
      expect(state.copy).assertEqual('Tap to tune');
      expect(state.imageSpanErrored).assertFalse();
      expect(state.colorSpaceName).assertEqual('SRGB');
      expect(state.sendableColorSpaceName).assertEqual('—');
    });

    it('cycles glyphs in the expected order and wraps to the start', 0, () => {
      const state = new BenchState();

      state.cycleGlyph();
      expect(state.sampleGlyph).assertEqual('g');

      state.cycleGlyph();
      expect(state.sampleGlyph).assertEqual('@');

      state.cycleGlyph();
      expect(state.sampleGlyph).assertEqual('7');

      state.cycleGlyph();
      expect(state.sampleGlyph).assertEqual('あ');

      state.cycleGlyph();
      expect(state.sampleGlyph).assertEqual('A');
    });

    it('falls back to the first glyph when the current value is outside the pool', 0, () => {
      const state = new BenchState();

      state.sampleGlyph = '?';
      state.cycleGlyph();

      expect(state.sampleGlyph).assertEqual('A');
    });

    it('cycles copy options in the expected order and wraps to the start', 0, () => {
      const state = new BenchState();

      state.cycleCopy();
      expect(state.copy).assertEqual('Read me small');

      state.cycleCopy();
      expect(state.copy).assertEqual('Glyph bench');

      state.cycleCopy();
      expect(state.copy).assertEqual('Wear well');

      state.cycleCopy();
      expect(state.copy).assertEqual('Tap to tune');
    });

    it('falls back to the first copy option when the current value is outside the pool', 0, () => {
      const state = new BenchState();

      state.copy = 'Unknown copy';
      state.cycleCopy();

      expect(state.copy).assertEqual('Tap to tune');
    });
  });
}
