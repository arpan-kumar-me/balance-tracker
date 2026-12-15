# Balance

An Apple-inspired personal productivity workspace built with HTML, CSS, JavaScript and Supabase.

## Features

- Daily intentions, priorities and deadlines
- Focus timer and manual session logging
- Habits and streaks
- Goals, DSA roadmap, academic, research, writing and career records
- Insights, notes, light/dark appearance and JSON backups
- Authenticated Supabase workspace with automatic saving and conflict detection
- Public Codeforces and GitHub profile statistics
- Codeforces submission history, unique solves, rating history and difficulty distribution; refresh on login after 24 hours
- Searchable Striver problem tracker with JSON import and revision statuses
- Rolling 30-day productivity analytics
- GitHub Actions syntax and deployment file validation

## Deploy

Import this repository into Netlify. No build command is required; publish directory is `.`. The included netlify.toml configures static hosting. Use HTTPS.

## Authentication

Create a confirmed email/password user in Supabase Authentication > Users. Sign in with that account in Balance. The hosted project URL and publishable key are preconfigured; no service-role key is needed. Disable public signups in Supabase if this is a personal-only installation.

## Database

The included schema.sql documents the deployed balance_state table and ownership policy. Apply it once only when provisioning a new project. Live workspace data is scoped to the authenticated user. Starter defaults are public source code.

## Current limitations

The Striver tracker requires an imported problem catalog; the complete official catalog is not bundled. Codeforces history is capped at 21,000 submissions per refresh and depends on browser access to the public API. Hierarchical goal rollups and comprehensive functional tests remain outstanding. Cloud sync saves the whole workspace and stops on detected conflicts; export a backup before reloading or signing out if sync fails. Authentication and multi-device sync still require end-to-end browser testing. Existing local-only data is not automatically migrated; export it from the old deployment and restore after login.

## Security

Never commit service-role keys, database passwords, or private backups. The browser uses a publishable API key and row-level security.
