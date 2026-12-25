# MORROW — database schema proposal

This is the proposed relational model, not an applied production migration. Tables will be introduced through ordered migrations as their features are implemented.

## Core entities

| Table | Purpose | Important constraints |
| --- | --- | --- |
| \`profiles\` | Public creator identity, keyed to \`auth.users\` | \`user_id\` primary key; case-insensitive unique username |
| \`profile_interests\` | User-selected creative interests | Unique \`(profile_id, category_id)\` |
| \`categories\` | Controlled creative taxonomy | Unique slug |
| \`works\` | Canonical published-work record | UUID; owner FK; format and status checks |
| \`work_media\` | Image metadata and storage paths | FK to work; MIME allow-list; ordered media |
| \`tags\` | Reusable normalized tags | Unique normalized slug |
| \`work_tags\` | Work/tag join | Composite primary key |
| \`drafts\` | Private, unpublished editor state | Owner FK; owner-only RLS |
| \`follows\` | Directed creator relationship | Unique follower/following pair; no self-follow |
| \`appreciations\` | One appreciation per user per work | Unique user/work pair |
| \`comments\` | Comments and one-level replies | Parent must belong to same work; no reply-to-reply |
| \`bookmarks\` | Private saved works | Unique user/work pair |
| \`collections\` | User-owned work collections | Owner FK; visibility check |
| \`collection_items\` | Works inside collections | Unique collection/work pair |
| \`notifications\` | Recipient activity inbox | Recipient FK; nullable actor/work/comment references |
| \`notification_preferences\` | Per-type delivery preferences | One row per user |
| \`blocks\` | Directed block relationships | Unique blocker/blocked pair; no self-block |
| \`reports\` | Private moderation submissions | Reporter identity never exposed through public queries |
| \`creator_xp_transactions\` | Immutable XP ledger | Unique idempotency key; server-only insert |
| \`creator_badges\` | Badge definitions | Unique key |
| \`profile_badges\` | Awarded badges | Unique profile/badge pair |
| \`editorial_recognitions\` | Editor's Pick and Featured Creator records | Issuer/admin audit fields |
| \`challenges\` | Manually managed creative prompts | Valid start/end window |
| \`challenge_submissions\` | Work submitted to a challenge | Unique challenge/work pair |

## Key column proposals

### profiles

- \`user_id uuid primary key references auth.users(id) on delete cascade\`
- \`username text not null\` with a unique index on \`lower(username)\`
- \`display_name text not null\`, \`bio text\`, \`avatar_path text\`
- \`onboarding_completed boolean not null default false\`
- \`created_at\`, \`updated_at\` as \`timestamptz\`

### works

- \`id uuid primary key\`, \`creator_id uuid not null references profiles(user_id)\`
- \`format text not null\` constrained to \`poetry | story | essay | visual\`
- \`title text not null\`, optional \`synopsis\`, \`body\`, \`caption\`, \`alt_text\`
- \`category_id uuid references categories(id)\`
- \`status text not null\` constrained to \`draft | published | under_review | removed\`
- \`published_at timestamptz\`, \`created_at\`, \`updated_at\`

Keep format-specific validation in server-side functions and database constraints where possible. For visual work, image metadata lives in \`work_media\`; the binary itself lives in Supabase Storage.

## Indexing plan

- \`profiles(lower(username))\` unique; text-search index for display name and bio when search is introduced
- \`works(status, published_at desc)\`, \`works(creator_id, published_at desc)\`, \`works(category_id, published_at desc)\`
- \`follows(follower_id, created_at desc)\` and \`follows(following_id, created_at desc)\`
- \`comments(work_id, created_at)\` and \`comments(parent_comment_id, created_at)\`
- \`notifications(recipient_id, read_at, created_at desc)\`
- \`collection_items(collection_id, position)\`
- GIN index on normalized tags/search vectors once query patterns are confirmed

All feed and activity queries use cursor pagination, not unbounded reads.

## RLS and authorization model

Enable RLS on every exposed table. Policies are based on \`auth.uid()\`, not client-supplied owner IDs.

- Profiles: public read of safe profile fields; only the owner can update their profile.
- Works: public read only when \`status = 'published'\`; owners can read and mutate their own drafts and works. Under-review/removed records are not public.
- Drafts: owner-only select/insert/update/delete.
- Follows, appreciations, comments, bookmarks and collections: actors can create only rows where the actor/owner equals \`auth.uid()\`; updates/deletes are restricted to the owning actor.
- Private collections and bookmarks: owner-only read.
- Notifications: recipient-only read and update of read state.
- Reports: reporter may submit and inspect only a safe acknowledgement; reporter identity is never exposed publicly.
- XP ledger, badge awards and editorial recognitions: client access is read-only for safe public summaries; inserts use trusted functions.
- Admin operations: role claims or a separately managed server-side authorization source; never a user-editable profile flag.

Storage uses separate private draft and published-media policies. Public URLs are generated only for media that has passed publication and moderation rules; draft uploads use private paths and signed access.

## Transactional operations

Use Postgres functions or transactions for follow/unfollow, appreciation toggles, reply validation, collection-item changes and XP award idempotency. Do not maintain authoritative counts by trusting client arithmetic.

## Privacy and retention

Account deletion must remove or anonymize profile-owned data according to the retention policy, revoke active sessions and clean up storage. Preserve only records required for safety, abuse prevention or legal obligations, with restricted access and a documented retention period.

## Decisions required before the first migration

1. Username rules and reserved-name list.
2. Whether public profiles are visible without an account.
3. Whether a published work can be unpublished or only removed.
4. Media size/dimension limits and image transformation strategy.
5. Legal retention windows for reports and moderation evidence.
