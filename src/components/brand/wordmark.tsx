import { StyleSheet, Text } from 'react-native';

import { brand } from '../../config/brand';
import { colors, fontFamilies } from '../../theme/tokens';

type WordmarkProps = {
  compact?: boolean;
};

export function Wordmark({ compact = false }: WordmarkProps) {
  return <Text style={[styles.wordmark, compact && styles.compact]}>{brand.wordmark}</Text>;
}

const styles = StyleSheet.create({
  wordmark: {
    color: colors.ink,
    fontFamily: fontFamilies.display,
    fontSize: 34,
    lineHeight: 38,
    letterSpacing: -0.8,
  },
  compact: {
    fontSize: 29,
    lineHeight: 33,
  },
});
