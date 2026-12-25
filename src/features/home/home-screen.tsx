import { Feather } from '@expo/vector-icons';
import { useRouter } from 'expo-router';
import { useState } from 'react';
import { Pressable, StyleSheet, Text, View } from 'react-native';

import { Wordmark } from '../../components/brand/wordmark';
import { EmptyState } from '../../components/ui/empty-state';
import { Page } from '../../components/ui/page';
import { colors, fontFamilies, radii, spacing } from '../../theme/tokens';
import { CREATIVE_CATEGORIES } from '../discovery/categories';

type FeedMode = 'for-you' | 'following';

export function HomeScreen() {
  const router = useRouter();
  const [feedMode, setFeedMode] = useState<FeedMode>('for-you');

  const emptyCopy =
    feedMode === 'following'
      ? {
          title: 'Your reading circle starts here.',
          description: 'Follow writers and artists you love. Their newest work will have a quiet place here.',
        }
      : {
          title: 'The first page is still blank.',
          description: 'When the community begins to publish, its poems, stories and images will appear here. Nothing has been filled with sample posts.',
        };

  return (
    <Page contentContainerStyle={styles.page}>
      <View style={styles.topBar}>
        <Wordmark />
        <Pressable
          accessibilityRole="button"
          accessibilityLabel="Explore creative work"
          hitSlop={10}
          onPress={() => router.push('/(tabs)/explore')}
          style={styles.searchButton}
        >
          <Feather name="search" size={20} color={colors.ink} />
        </Pressable>
      </View>

      <View style={styles.intro}>
        <Text style={styles.eyebrow}>A HOME FOR WHAT YOU CREATE</Text>
        <Text style={styles.headline}>Every voice{'\n'}has a place here.</Text>
        <Text style={styles.subheading}>
          A poem, a story, a sketch, a photograph. Discover the small worlds people make and share.
        </Text>
      </View>

      <View style={styles.categorySection}>
        <Text style={styles.sectionLabel}>CHOOSE A WAY TO EXPRESS</Text>
        <View style={styles.categoryRow}>
          {CREATIVE_CATEGORIES.slice(0, 4).map((category) => (
            <View key={category.slug} style={styles.categoryPill}>
              <Text style={styles.categoryText}>{category.name}</Text>
            </View>
          ))}
        </View>
      </View>

      <View style={styles.feedSection}>
        <View style={styles.feedHeading}>
          <Text style={styles.sectionLabel}>FROM THE COMMUNITY</Text>
          <Feather name="sliders" size={16} color={colors.muted} />
        </View>

        <View style={styles.feedTabs}>
          <Pressable
            accessibilityRole="tab"
            accessibilityState={{ selected: feedMode === 'for-you' }}
            onPress={() => setFeedMode('for-you')}
            style={styles.feedTab}
          >
            <Text style={[styles.feedTabText, feedMode === 'for-you' && styles.feedTabTextActive]}>
              For you
            </Text>
            {feedMode === 'for-you' ? <View style={styles.activeUnderline} /> : null}
          </Pressable>
          <Pressable
            accessibilityRole="tab"
            accessibilityState={{ selected: feedMode === 'following' }}
            onPress={() => setFeedMode('following')}
            style={styles.feedTab}
          >
            <Text style={[styles.feedTabText, feedMode === 'following' && styles.feedTabTextActive]}>
              Following
            </Text>
            {feedMode === 'following' ? <View style={styles.activeUnderline} /> : null}
          </Pressable>
        </View>

        <EmptyState
          icon="feather"
          title={emptyCopy.title}
          description={emptyCopy.description}
          actionLabel="Browse creative forms"
          onAction={() => router.push('/(tabs)/explore')}
        />
      </View>
    </Page>
  );
}

const styles = StyleSheet.create({
  page: { paddingBottom: spacing.md },
  topBar: {
    minHeight: 46,
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  searchButton: {
    width: 42,
    height: 42,
    alignItems: 'center',
    justifyContent: 'center',
    borderRadius: radii.pill,
  },
  intro: { marginTop: spacing.xxl },
  eyebrow: {
    color: colors.accent,
    fontFamily: fontFamilies.semibold,
    fontSize: 10,
    letterSpacing: 1.6,
  },
  headline: {
    marginTop: spacing.sm,
    color: colors.ink,
    fontFamily: fontFamilies.display,
    fontSize: 48,
    lineHeight: 50,
    letterSpacing: -0.9,
  },
  subheading: {
    marginTop: spacing.md,
    maxWidth: 330,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
    lineHeight: 23,
  },
  categorySection: { marginTop: spacing.section },
  sectionLabel: {
    color: colors.muted,
    fontFamily: fontFamilies.semibold,
    fontSize: 10,
    letterSpacing: 1.3,
  },
  categoryRow: {
    flexDirection: 'row',
    flexWrap: 'wrap',
    gap: spacing.xs,
    marginTop: spacing.md,
  },
  categoryPill: {
    borderWidth: 1,
    borderColor: colors.border,
    borderRadius: radii.pill,
    paddingHorizontal: spacing.md,
    paddingVertical: 9,
    backgroundColor: colors.surface,
  },
  categoryText: {
    color: colors.ink,
    fontFamily: fontFamilies.medium,
    fontSize: 12,
  },
  feedSection: {
    marginTop: spacing.section,
    borderTopWidth: 1,
    borderTopColor: colors.border,
    paddingTop: spacing.lg,
  },
  feedHeading: {
    flexDirection: 'row',
    alignItems: 'center',
    justifyContent: 'space-between',
  },
  feedTabs: {
    flexDirection: 'row',
    gap: spacing.xl,
    marginTop: spacing.lg,
    borderBottomWidth: 1,
    borderBottomColor: colors.border,
  },
  feedTab: { paddingBottom: spacing.sm, position: 'relative' },
  feedTabText: {
    color: colors.muted,
    fontFamily: fontFamilies.medium,
    fontSize: 14,
  },
  feedTabTextActive: {
    color: colors.ink,
    fontFamily: fontFamilies.semibold,
  },
  activeUnderline: {
    position: 'absolute',
    bottom: -1,
    left: 0,
    right: 0,
    height: 2,
    backgroundColor: colors.accent,
  },
});
