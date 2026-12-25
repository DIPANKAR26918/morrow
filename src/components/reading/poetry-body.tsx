import { StyleSheet, Text, View } from 'react-native';

import { colors, fontFamilies, spacing } from '../../theme/tokens';

type PoetryBodyProps = {
  body: string;
};

/**
 * Poetry layout keeps intentional line breaks inside stanzas and gives each
 * stanza its own breathing space. It does not justify or flatten the text.
 */
export function PoetryBody({ body }: PoetryBodyProps) {
  const normalizedBody = body.replace(/\r\n/g, '\n');
  const stanzas = normalizedBody.split(/\n[ \t]*\n+/);

  return (
    <View style={styles.container}>
      {stanzas.map((stanza, index) => (
        <Text key={index} selectable style={styles.stanza}>
          {stanza}
        </Text>
      ))}
    </View>
  );
}

const styles = StyleSheet.create({
  container: {
    alignItems: 'flex-start',
  },
  stanza: {
    width: '100%',
    marginBottom: spacing.lg,
    color: colors.ink,
    fontFamily: fontFamilies.reading,
    fontSize: 18,
    lineHeight: 33,
    letterSpacing: 0.05,
  },
});
