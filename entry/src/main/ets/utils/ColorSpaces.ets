import colorSpaceManager from '@ohos.graphics.colorSpaceManager';
import sendableColorSpaceManager from '@ohos.graphics.sendableColorSpaceManager';
import { BenchColorSpace } from '../model/BenchState';

const COLOR_MANAGER_CAP: string = 'SystemCapability.Graphic.Graphic2D.ColorManager.Core';

export interface ColorSpaceBundle {
  main: colorSpaceManager.ColorSpaceManager | null;
  sendable: sendableColorSpaceManager.ColorSpaceManager | null;
  mainLabel: string;
  sendableLabel: string;
}

export function createBundle(name: BenchColorSpace): ColorSpaceBundle {
  let main: colorSpaceManager.ColorSpaceManager | null = null;
  let mainLabel: string = `unavailable · ${name}`;
  let sendable: sendableColorSpaceManager.ColorSpaceManager | null = null;
  let sendableLabel: string = 'unavailable';


  if (canIUse(COLOR_MANAGER_CAP)) {
    let kind: colorSpaceManager.ColorSpace;
    switch (name) {
      case 'DCI_P3':
        kind = colorSpaceManager.ColorSpace.DCI_P3;
        break;
      case 'ADOBE_RGB_1998':
        kind = colorSpaceManager.ColorSpace.ADOBE_RGB_1998;
        break;
      default:
        kind = colorSpaceManager.ColorSpace.SRGB;
        break;
    }

    try {
      main = colorSpaceManager.create(kind);
      mainLabel = `main · ${name}`;
    } catch (e) {
    }

    try {
      sendable = sendableColorSpaceManager.create(kind);
      sendableLabel = `sendable · ${name}`;
    } catch (e) {
    }
  }

  return { main, sendable, mainLabel, sendableLabel };
}

export function swatchColorFor(name: BenchColorSpace): ResourceColor {
  switch (name) {
    case 'DCI_P3':
      return '#FF3B30';
    case 'ADOBE_RGB_1998':
      return '#1E8A3C';
    default:
      return '#2F6BFF';
  }
}
