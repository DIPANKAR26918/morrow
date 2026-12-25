import { StyleSheet, Text, View } from 'react-native';

import { colors, fontFamilies, spacing } from '../../theme/tokens';

type ProseBodyProps = {
  body: string;
};

/**
 * Long-form copy is split into readable paragraphs. Single line breaks inside
 * a paragraph are preserved, which is useful for intentional author formatting.
 */
export function ProseBody({ body }: ProseBodyProps) {
  const normalizedBody = body.replace(/\r\n/g, '\n');
  const paragraphs = normalizedBody.split(/\n[ \t]*\n+/);

  return (
    <View style={styles.container}>
      {paragraphs.map((paragraph, index) => (
        <Text key={index} selectable style={styles.paragraph}>
          {paragraph}
        </Text>
      ))}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    width: '100%',
  },
  paragraph: {
    marginBottom: spacing.lg,
    color: colors.ink,
    fontFamily: fontFamilies.reading,
    fontSize: 17,
    lineHeight: 31,
    letterSpacing: 0,
  },
});
