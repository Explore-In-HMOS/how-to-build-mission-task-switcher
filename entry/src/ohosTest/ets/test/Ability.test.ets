import { describe, it, expect } from '@ohos/hypium';
import { BenchState } from '../../../main/ets/model/BenchState';

export default function abilityTest() {
  describe('BenchStateOhosTest', () => {
    it('keeps copy and glyph cycles independent from each other', 0, () => {
      const state = new BenchState();

      state.cycleGlyph();
      state.cycleGlyph();
      state.cycleCopy();

      expect(state.sampleGlyph).assertEqual('@');
      expect(state.copy).assertEqual('Read me small');
    });

    it('preserves unrelated shared state while bench controls are cycled', 0, () => {
      const state = new BenchState();

      state.familyName = 'Test Family';
      state.weight = 700;
      state.width = 115;
      state.colorSpaceName = 'DCI_P3';
      state.sendableColorSpaceName = 'sendable · DCI_P3';
      state.imageSpanErrored = true;

      state.cycleGlyph();
      state.cycleCopy();

      expect(state.familyName).assertEqual('Test Family');
      expect(state.weight).assertEqual(700);
      expect(state.width).assertEqual(115);
      expect(state.colorSpaceName).assertEqual('DCI_P3');
      expect(state.sendableColorSpaceName).assertEqual('sendable · DCI_P3');
      expect(state.imageSpanErrored).assertTrue();
      expect(state.sampleGlyph).assertEqual('g');
      expect(state.copy).assertEqual('Read me small');
    });
  });
}
