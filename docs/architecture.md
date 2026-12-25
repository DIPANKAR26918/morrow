# MORROW — application architecture

## Direction

MORROW uses React Native, Expo and TypeScript. Expo Router owns navigation; PostgreSQL and Supabase own durable application data and authorization.

The repository contained only the generated Flutter counter template. The product brief specifies React Native + Expo, so this foundation replaces that unused template instead of keeping two competing application roots. No custom Flutter feature code was present to preserve.

## Runtime boundaries

\`\`\`text
app/                         Route declarations and navigation only
src/
  components/                Reusable presentational components
  config/                    Brand identity and runtime configuration
  features/
    auth/                    Signup, login, recovery and onboarding
    profiles/                Creator identity, profile and follows
    content/                 Work types, editors, drafts and publishing
    feed/                    Following and recommendation feeds
    discovery/               Search, categories and New Voices
    engagement/              Appreciations, comments and bookmarks
    collections/             Private and public collections
    activity/                In-app notifications and preferences
    recognition/             XP, levels, badges and editorial picks
    moderation/               Reports, blocks and review state
  lib/                       Supabase client and shared infrastructure
  state/                     Small cross-screen client state
  theme/                     Design tokens and typography
docs/                        Architecture, schema and decisions
supabase/migrations/         Ordered PostgreSQL migrations
\`\`\`

Feature modules own their domain types, repositories, query hooks and screen components. Shared components remain domain-agnostic.

## Data flow

1. A route renders a feature screen.
2. The screen calls a feature hook; it does not issue raw database requests.
3. Query hooks use TanStack Query for server state and cache invalidation.
4. Feature repositories encapsulate Supabase queries and RPC calls.
5. PostgreSQL constraints, RLS and trusted server-side functions enforce invariants.
6. Zustand is reserved for transient client state, not a second cache of server records.

Forms use React Hook Form with Zod schemas. Media uploads use a dedicated service and private draft storage. Privileged operations belong in Edge Functions or Postgres functions, never in a client-held service-role key.

## Navigation contract

- Home — Following and For You feeds
- Explore — categories, search, New Voices and featured creators
- Create — format selector and publishing editors
- Activity — notifications and preferences
- Profile — the current user's creative portfolio

Authentication routes live outside the tab group. Protected routes redirect only after the persisted session has been resolved; authenticated screens must not flash while loading.

## Branding and design system

Brand name, wordmark and tagline are centralized in \`src/config/brand.ts\`. Screen components must not hardcode brand names.

Tokens in \`src/theme/tokens.ts\` define the initial palette, spacing, radii and type families:

- Canvas: \`#F7F5F0\`
- Surface: \`#FFFFFF\`
- Ink: \`#20211F\`
- Muted: \`#77756F\`
- Accent: \`#315EAB\`
- Border: \`#E8E5DE\`
- Display: Instrument Serif
- Interface: Inter
- Long-form reading: Literata

The first release uses the light palette. Tokens allow a dark theme to be introduced without rewriting feature screens. Reading presentation is a first-class part of the product, not a skin applied to generic cards:

- Poetry uses Literata, left-aligned authorial line breaks and visible stanza separation. It is never justified or collapsed into a paragraph.
- Stories and essays use a comfortable reading measure, clear paragraph rhythm and restrained title/synopsis hierarchy.
- Visual work gives the image priority; captions and creator context remain secondary.
- Inter is reserved for controls, metadata and navigation. Instrument Serif carries expressive display headings; Literata is reserved for the act of reading.

The shared `PoetryBody` and `ProseBody` components establish the first two reading primitives. Feed cards and full reading screens will compose them in later phases rather than rendering every format inside one interchangeable social card.

## Backend and security boundaries

- The client uses only a Supabase publishable key.
- Every exposed user-data table has RLS enabled.
- Public reads are limited to published, non-removed work and profile fields intended for public display.
- Drafts and draft media remain private to their owner.
- XP writes, moderation actions, admin actions and other privileged state changes are server-controlled.
- Block relationships are respected by feed, search, profile and interaction queries.
- Storage paths are owner-scoped and validated server-side.

The proposed entities and constraints are documented in [database-schema.md](database-schema.md). Migrations are introduced alongside each data workflow and tested against real sessions and RLS.

## Delivery sequence

1. Foundation and design system — implemented in this branch
2. Authentication and onboarding
3. Creator profiles and user management
4. Publishing, format-specific editors and private drafts
5. Typed content rendering and paginated home feeds
6. Follows, appreciations, comments and bookmarks
7. Explore, search and explainable discovery
8. Collections and activity
9. XP, badges and editorial recognition
10. Moderation, administration, privacy and release hardening

Each phase must ship with migrations (where applicable), typed data access, loading/error/empty states, permission tests and a successful CI run before the next phase begins.
