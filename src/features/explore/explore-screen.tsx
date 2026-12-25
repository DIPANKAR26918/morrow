import { Feather } from '@expo/vector-icons';
import { useMemo, useState } from 'react';
import { Pressable, StyleSheet, Text, TextInput, View } from 'react-native';

import { Wordmark } from '../../components/brand/wordmark';
import { Page } from '../../components/ui/page';
import { colors, fontFamilies, radii, spacing } from '../../theme/tokens';
import { CREATIVE_CATEGORIES } from '../discovery/categories';

export function ExploreScreen() {
  const [query, setQuery] = useState('');

  const visibleCategories = useMemo(() => {
    const normalizedQuery = query.trim().toLowerCase();

    if (!normalizedQuery) {
      return CREATIVE_CATEGORIES;
    }

    return CREATIVE_CATEGORIES.filter((category) =>
      [category.name, category.description, category.slug]
        .join(' ')
        .toLowerCase()
        .includes(normalizedQuery),
    );
  }, [query]);

  return (
    <Page>
      <Wordmark compact />
      <Text style={styles.eyebrow}>LOOK A LITTLE CLOSER</Text>
      <Text style={styles.heading}>Find what{'\n'}moves you.</Text>
      <Text style={styles.description}>
        A good story can begin with a sentence. A photograph can hold a whole afternoon.
        Find the form that feels like yours.
      </Text>

      <View style={styles.searchField}>
        <Feather name="search" size={18} color={colors.muted} />
        <TextInput
          accessibilityLabel="Search creative forms"
          autoCapitalize="none"
          autoCorrect={false}
          onChangeText={setQuery}
          placeholder="Search a creative form"
          placeholderTextColor={colors.subtle}
          returnKeyType="search"
          style={styles.searchInput}
          value={query}
        />
        {query.length > 0 ? (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel="Clear search"
            hitSlop={8}
            onPress={() => setQuery('')}
          >
            <Feather name="x" size={17} color={colors.muted} />
          </Pressable>
        ) : null}
      </View>

      <View style={styles.sectionHeader}>
        <Text style={styles.sectionLabel}>A LIBRARY OF FORMS</Text>
        <Text style={styles.count}>{visibleCategories.length.toString().padStart(2, '0')}</Text>
      </View>

      <View style={styles.categoryList}>
        {visibleCategories.map((category, index) => (
          <View key={category.slug} style={styles.categoryItem}>
            <Text style={styles.number}>{(index + 1).toString().padStart(2, '0')}</Text>
            <View style={styles.categoryCopy}>
              <Text style={styles.categoryName}>{category.name}</Text>
              <Text style={styles.categoryDescription}>{category.description}</Text>
            </View>
            <Feather name="arrow-up-right" size={17} color={colors.subtle} />
          </View>
        ))}
        {visibleCategories.length === 0 ? (
          <Text style={styles.noResults}>No creative forms match “{query}”.</Text>
        ) : null}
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
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
    lineHeight: 22,
    maxWidth: 330,
  },
  searchField: {
    minHeight: 50,
    marginTop: spacing.xxl,
    paddingHorizontal: spacing.md,
    flexDirection: 'row',
    alignItems: 'center',
    gap: spacing.sm,
    borderWidth: 1,
    borderColor: colors.border,
    borderRadius: radii.medium,
    backgroundColor: colors.surface,
  },
  searchInput: {
    flex: 1,
    minWidth: 0,
    paddingVertical: spacing.sm,
    color: colors.ink,
    fontFamily: fontFamilies.interface,
    fontSize: 14,
  },
  sectionHeader: {
    marginTop: spacing.section,
    paddingBottom: spacing.md,
    flexDirection: 'row',
    justifyContent: 'space-between',
    borderBottomWidth: 1,
    borderBottomColor: colors.border,
  },
  sectionLabel: {
    color: colors.muted,
    fontFamily: fontFamilies.semibold,
    fontSize: 10,
    letterSpacing: 1.3,
  },
  count: {
    color: colors.subtle,
    fontFamily: fontFamilies.medium,
    fontSize: 11,
  },
  categoryList: { paddingBottom: spacing.xxl },
  categoryItem: {
    minHeight: 76,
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
  categoryCopy: { flex: 1, paddingVertical: spacing.md },
  categoryName: {
    color: colors.ink,
    fontFamily: fontFamilies.display,
    fontSize: 25,
    lineHeight: 29,
  },
  categoryDescription: {
    marginTop: 3,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 12,
  },
  noResults: {
    paddingVertical: spacing.xl,
    color: colors.muted,
    fontFamily: fontFamilies.interface,
    fontSize: 13,
  },
});
