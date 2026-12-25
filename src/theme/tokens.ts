export const colors = {
  canvas: '#F7F5F0',
  surface: '#FFFFFF',
  ink: '#20211F',
  muted: '#77756F',
  accent: '#315EAB',
  accentWash: '#EAF0FA',
  border: '#E8E5DE',
  softBorder: '#F0EEE8',
  subtle: '#A6A39B',
  danger: '#A34E45',
} as const;

export const fontFamilies = {
  display: 'InstrumentSerif',
  displayItalic: 'InstrumentSerifItalic',
  interface: 'Inter',
  medium: 'InterMedium',
  semibold: 'InterSemiBold',
  bold: 'InterBold',
  reading: 'Literata',
  readingItalic: 'LiterataItalic',
} as const;

export const spacing = {
  xxs: 4,
  xs: 8,
  sm: 12,
  md: 16,
  lg: 20,
  xl: 24,
  xxl: 32,
  section: 40,
} as const;

export const radii = {
  small: 10,
  medium: 15,
  large: 22,
  pill: 999,
} as const;
