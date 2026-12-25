# MORROW — Flutter application architecture

## Current architecture

MORROW is a Flutter / Dart application. This repository's original Flutter scaffold is retained and used as the application platform. React Native and Expo are not part of the project.

\`\`\`text
lib/
  main.dart
  app/
    morrow_app.dart
  core/
    theme/
      morrow_theme.dart
    widgets/
      editorial_widgets.dart
  features/
    navigation/
      morrow_shell.dart
    home/
    explore/
    create/
    activity/
    profile/
    discovery/
    content/
\`\`\`

Screens are grouped by feature. Shared visual primitives and design tokens are kept outside feature implementations. The application shell owns top-level navigation; feature screens do not directly own the global navigation state.

## Visual design architecture

- A single source of truth for palette, spacing and corner radii.
- Instrument Serif is used for editorial display hierarchy.
- Inter is used for controls, labels and navigation.
- Literata is used for long-form reading.
- Poetry and prose have separate reading components.
- Shared page width is constrained on larger screens.
- Mobile uses a five-destination bottom navigation; wider layouts use a left navigation rail.

The light editorial palette is the first release target. Theme tokens are centralized so a dark appearance can be added without rewriting feature widgets.

## Data ownership

The backend is intentionally not selected or implemented in this phase. UI state such as the selected tab, local category query, and temporary composer preview remains in Flutter widget state.

No repository, API client, authentication client, database, storage service, analytics SDK, push service, or server secret is present.

## Backend decision boundary

A later architecture decision will compare Firebase, Supabase and a custom backend against:
- Authentication providers and account lifecycle
- Relational versus document data needs
- Media storage and delivery
- Feed pagination and recommendation
- Social interaction consistency
- Notifications and background work
- Moderation and audit history
- Operating cost, data portability and maintenance burden

The chosen provider must sit behind feature-owned repositories/services. Screens should not depend directly on provider-specific SDK calls.

## Delivery sequence

1. Flutter foundation and design system — current phase
2. Navigation, onboarding and authentication UI
3. Creator profile UI and account settings
4. Format-specific publishing editors and preview
5. Feed and content presentation
6. Social interaction flows
7. Explore, search and discovery
8. Collections and activity
9. Recognition and challenges
10. Backend connection, authorization, moderation and release hardening

The backend connection should be added only after the product owner chooses the backend direction.
