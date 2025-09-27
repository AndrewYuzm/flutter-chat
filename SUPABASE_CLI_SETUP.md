# Supabase Cloud Deployment Guide

1. **Install prerequisites**
   - Ensure Node.js 18+ and npm are available (`node -v`, `npm -v`).
   - Install the Supabase CLI on demand via `npx --yes supabase --help`.

2. **Authenticate the CLI**
   ```bash
   export SUPABASE_ACCESS_TOKEN=your_access_token
   ```
   Generate the token from https://app.supabase.com/account/tokens.

3. **Link the project**
   ```bash
   cd $(git rev-parse --show-toplevel)/supabase
   npx --yes supabase link --project-ref YOUR_PROJECT_REF
   ```

4. **Review migrations**
   - SQL lives under `supabase/migrations/`.
   - Update or add files as needed, then commit.

5. **Deploy to Supabase Cloud**
   ```bash
   ./deploy_supabase.sh
   ```
   The script runs `npx supabase db push` to apply migrations to the linked cloud project.

6. **Check project health**
   ```bash
   ./status_supabase.sh
   ```
   Shows service status for the linked Supabase project.

7. **Update Flutter configuration**
   - Copy the project URL and anon key (`Project Settings → API`).
   - Set them in `lib/main.dart` or inject via runtime configuration.

