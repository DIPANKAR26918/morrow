import { Feather } from '@expo/vector-icons';
import { StyleSheet, Text, View } from 'react-native';

import { Wordmark } from '../../components/brand/wordmark';
import { Page } from '../../components/ui/page';
import { colors, fontFamilies, radii, spacing } from '../../theme/tokens';

export function ProfileScreen() {
  return (
    <Page>
      <Wordmark compact />
      <Text style={styles.eyebrow}>YOUR CREATIVE IDENTITY</Text>
      <Text style={styles.heading}>A page that{'\n'}feels like you.</Text>
      <Text style={styles.description}>
        Your profile will bring your published work, creative interests and collections
        together in one considered place.
      </Text>

      <View style={styles.preview}>
        <View style={styles.avatar}>
          <Feather name="user" size={24} color={colors.accent} />
        </View>
        <View style={styles.previewCopy}>
          <Text style={styles.previewTitle}>Your name, your point of view.</Text>
          <Text style={styles.previewSubtitle}>
            A bio, a selection of interests and the work you choose to feature.
          </Text>
        </View>
      </View>

      <View style={styles.rule} />
      <Text style={styles.footnote}>
        Account creation and profile setup are built in the authentication and profile
        phases. This screen does not invent a signed-in identity.
      </Text>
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
    letterSpacing: -0.8,
  },
  description: {
    marginTop: spacing.md,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
    lineHeight: 22,
    maxWidth: 330,
  },
  preview: {
    marginTop: spacing.section,
    paddingVertical: spacing.lg,
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    borderTopWidth: 1,
    borderBottomWidth: 1,
    borderColor: colors.border,
  },
  avatar: {
    width: 56,
    height: 56,
    borderRadius: radii.pill,
    backgroundColor: colors.accentWash,
    alignItems: 'center',
    justifyContent: 'center',
  },
  previewCopy: { flex: 1 },
  previewTitle: {
    color: colors.ink,
    fontFamily: fontFamilies.semibold,
    fontSize: 13,
  },
  previewSubtitle: {
    marginTop: 5,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 12,
    lineHeight: 18,
  },
  rule: {
    height: 1,
    marginTop: spacing.xxl,
    backgroundColor: colors.border,
  },
  footnote: {
    marginTop: spacing.md,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 12,
    lineHeight: 19,
  },
});
