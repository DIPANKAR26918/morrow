# Backend decision — intentionally deferred

No backend is implemented in the current phase.

The application must remain provider-agnostic while the frontend, content formats and user journeys are shaped.

## Options to evaluate later

| Option | Potential strengths | Questions to resolve |
| --- | --- | --- |
| Firebase | Integrated authentication, document database, storage and messaging | Feed/query model, relational constraints, cost at scale and data portability |
| Supabase | PostgreSQL, SQL joins, RLS, Auth, Storage and Realtime | Realtime scope, operational limits, query/index design and function hosting |
| Custom backend | Full control over API, data model, jobs and infrastructure | Hosting, security, migrations, observability, scaling and ongoing maintenance |

## Decision criteria

1. Fit for creator profiles, works, tags, follows, comments and collections.
2. Authorization rules for private drafts, blocked accounts, reports and moderation.
3. Feed queries and cursor pagination.
4. Media lifecycle, image transformation and CDN delivery.
5. Push notifications, background tasks and scheduled challenge workflows.
6. Exportability and long-term ownership of creator data.
7. Actual projected cost at early and growing usage.

## Integration rule

Do not import Firebase, Supabase or a custom API client into presentation widgets. Introduce feature-owned repositories and interfaces, then implement the selected provider behind those boundaries.

No credentials, project URLs, service-role keys, database passwords or other secrets belong in this repository's client code.
