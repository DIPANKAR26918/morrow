# MORROW

**A home for what you create.**

MORROW is an independent creative community for poetry, stories, essays, visual art and photography. It combines the considered feel of an editorial publication with the familiar interactions of a social network.

## Product principles

- The work comes before engagement metrics.
- Beginners and established creators belong on the same platform.
- Poetry, long-form writing and visual work receive presentation suited to their format.
- Discovery makes room for new voices, not only already-popular creators.
- Creators retain ownership of their original work.

## Technology

- React Native 0.88, Expo SDK 58 and TypeScript
- Expo Router for file-based navigation
- Supabase Auth, PostgreSQL, Storage and Realtime (connected in later phases)
- TanStack Query for server state
- Zustand for lightweight client state
- React Hook Form and Zod for forms and validation

Expo SDK 58 is the current stable SDK line and targets React Native 0.88, React 19.3 and React Native Web 0.21. Node.js 22.13 or newer is required. Keep Expo-managed native dependencies aligned by using `npx expo install --fix` and verify with `npx expo-doctor`.

## Run locally

1. Install Node.js 22.13+ and npm.
2. Install dependencies:

   ```bash
   npm install
   npx expo install --fix
   ```

3. Start the development server:

   ```bash
   npx expo start
   ```

4. Use the shortcuts for a target platform:

   ```bash
   npm run android
   npm run ios
   npm run web
   ```

5. Check TypeScript and SDK compatibility:

   ```bash
   npm run typecheck
   npx expo-doctor
   ```

Copy `.env.example` to `.env` when the Supabase project is ready. Only a Supabase publishable key may be included in the client. Never expose a service-role key or database password.

## Implementation status

### Phase 1 — foundation

- [x] Expo / React Native application root
- [x] Five primary navigation destinations
- [x] Centralized brand configuration and editorial design tokens
- [x] Instrument Serif, Inter and Literata typography
- [x] Separate poetry stanza and prose paragraph renderers
- [x] Honest empty states; no fabricated creators, posts or activity
- [x] Architecture and database proposals

### Upcoming phases

1. Authentication and onboarding
2. Creator profiles and user management
3. Publishing, format-specific editors and private drafts
4. Typed work presentation and paginated home feeds
5. Following and social interactions
6. Explore and search
7. Collections and activity
8. XP and recognition
9. Moderation, security review and end-to-end testing

This branch is the application foundation, not a completed or backend-connected MVP. Core screens intentionally remain empty until real data and workflows are implemented.

## Project structure

```text
app/                    Expo Router routes and navigation
src/
  components/           Shared UI and reading primitives
  config/               Brand and runtime configuration
  features/             Feature-owned screens and domain types
  theme/                Design tokens
docs/                   Architecture and schema proposals
supabase/migrations/    Ordered PostgreSQL migrations (added per phase)
```

See [docs/architecture.md](docs/architecture.md) and [docs/database-schema.md](docs/database-schema.md).
