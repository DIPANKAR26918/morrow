import { Feather } from '@expo/vector-icons';
import { StyleSheet, Text, View } from 'react-native';

import { Wordmark } from '../../components/brand/wordmark';
import { Page } from '../../components/ui/page';
import { colors, fontFamilies, spacing } from '../../theme/tokens';

const FORMATS = [
  { number: '01', title: 'Poetry', detail: 'Give language its own shape.' },
  { number: '02', title: 'Short story', detail: 'Build a world in a few pages.' },
  { number: '03', title: 'Text & essay', detail: 'Make space for an idea.' },
  { number: '04', title: 'Visual art', detail: 'Share an image or photograph.' },
];

export function CreateScreen() {
  return (
    <Page>
      <Wordmark compact />
      <Text style={styles.eyebrow}>YOUR WRITING DESK</Text>
      <Text style={styles.heading}>Let the idea{'\n'}find its form.</Text>
      <Text style={styles.description}>
        A poem needs room for silence. A story needs space to unfold. Choose a form and give
        your idea the page it deserves.
      </Text>

      <View style={styles.formats}>
        {FORMATS.map((format) => (
          <View key={format.number} style={styles.formatRow}>
            <Text style={styles.number}>{format.number}</Text>
            <View style={styles.formatCopy}>
              <Text style={styles.formatTitle}>{format.title}</Text>
              <Text style={styles.formatDetail}>{format.detail}</Text>
            </View>
            <Feather name="arrow-up-right" size={17} color={colors.subtle} />
          </View>
        ))}
      </View>

      <View style={styles.note}>
        <Feather name="edit-3" size={16} color={colors.accent} />
        <Text style={styles.noteText}>
          Poems will keep their line breaks. Stories will open into a calm reading page. Private
          drafts and publishing tools are coming in the next build stage.
        </Text>
      </View>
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
    maxWidth: 330,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
    lineHeight: 22,
  },
  formats: {
    marginTop: spacing.section,
    borderTopWidth: 1,
    borderTopColor: colors.border,
  },
  formatRow: {
    minHeight: 84,
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.md,
    borderBottomWidth: 1,
    borderBottomColor: colors.border,
  },
  number: {
    width: 24,
    color: colors.subtle,
    fontFamily: fontFamilies.medium,
    fontSize: 11,
  },
  formatCopy: { flex: 1, paddingVertical: spacing.md },
  formatTitle: {
    color: colors.ink,
    fontFamily: fontFamilies.display,
    fontSize: 27,
    lineHeight: 31,
  },
  formatDetail: {
    marginTop: 3,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 12,
  },
  note: {
    marginTop: spacing.xxl,
    padding: spacing.md,
    flexDirection: 'row',
    alignItems: 'flex-start',
    gap: spacing.sm,
    backgroundColor: colors.accentWash,
    borderRadius: 14,
  },
  noteText: {
    flex: 1,
    color: colors.ink,
    fontFamily: fontFamilies.interface,
    fontSize: 12,
    lineHeight: 19,
  },
});
