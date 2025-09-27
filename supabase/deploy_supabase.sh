#!/bin/bash
set -euo pipefail

# Ensure SUPABASE_ACCESS_TOKEN is available and project is linked before running.
npx --yes supabase db push
