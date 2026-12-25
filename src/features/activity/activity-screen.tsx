import { StyleSheet, Text } from 'react-native';

import { Wordmark } from '../../components/brand/wordmark';
import { EmptyState } from '../../components/ui/empty-state';
import { Page } from '../../components/ui/page';
import { colors, fontFamilies, spacing } from '../../theme/tokens';

export function ActivityScreen() {
  return (
    <Page>
      <Wordmark compact />
      <Text style={styles.eyebrow}>YOUR COMMUNITY</Text>
      <Text style={styles.heading}>A little{'\n'}recognition.</Text>
      <Text style={styles.description}>
        Replies, appreciations and new connections will gather here. Only real activity
        will appear in this space.
      </Text>
      <EmptyState
        icon="bell"
        title="Nothing to catch up on."
        description="When someone responds to your work or follows your page, you will find it here."
      />
    </Page>
  );
}

const styles = StyleSheet.create({
  eyebrow: {
    marginTop: spacing.section,
    color: colors.accent,
    fontFamily: fontFamilies.semibold,
    fontSize: 10,
    letterSpacing: 1.5,
  },
  heading: {
    marginTop: spacing.sm,
    color: colors.ink,
    fontFamily: fontFamilies.display,
    fontSize: 46,
    lineHeight: 48,
  },
  description: {
    marginTop: spacing.md,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
    lineHeight: 22,
    maxWidth: 330,
  },
});
