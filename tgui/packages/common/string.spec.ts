import { pluralizeRussian } from './string';

describe('pluralizeRussian', () => {
  const unit = (n: number | string) =>
    pluralizeRussian(n, 'юнит', 'юнита', 'юнитов');

  test('handles standard integer forms', () => {
    expect(unit(0)).toBe('юнитов');
    expect(unit(1)).toBe('юнит');
    expect(unit(2)).toBe('юнита');
    expect(unit(4)).toBe('юнита');
    expect(unit(5)).toBe('юнитов');
    expect(unit(11)).toBe('юнитов');
    expect(unit(12)).toBe('юнитов');
    expect(unit(14)).toBe('юнитов');
    expect(unit(21)).toBe('юнит');
    expect(unit(22)).toBe('юнита');
    expect(unit(25)).toBe('юнитов');
    expect(unit(101)).toBe('юнит');
    expect(unit(111)).toBe('юнитов');
  });

  test('handles fractional values and dotted strings', () => {
    expect(unit(1.5)).toBe('юнита');
    expect(unit('1.0')).toBe('юнита');
  });

  test('handles negative numbers', () => {
    expect(unit(-1)).toBe('юнит');
    expect(unit(-2)).toBe('юнита');
    expect(unit(-5)).toBe('юнитов');
  });

  test('defaults five to two when omitted', () => {
    expect(pluralizeRussian(5, 'секунда', 'секунды')).toBe('секунды');
  });
});
