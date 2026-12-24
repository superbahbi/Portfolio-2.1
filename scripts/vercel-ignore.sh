#!/bin/bash
# Vercel ignoreCommand: exit 0 skips the build, exit 1 runs it.
# Builds only when website files changed. Any doubt means build.
set -u

if [ "${VERCEL_ENV:-}" = production ] && [ -z "${VERCEL_GIT_PREVIOUS_SHA:-}" ]; then
  echo "production without a previous commit, building"
  exit 1
fi

base="${VERCEL_GIT_PREVIOUS_SHA:-HEAD^}"

if git diff --quiet "$base" HEAD -- :/src :/public :/next.config.js :/package.json :/pnpm-lock.yaml :/postcss.config.js :/tailwind.config.ts :/tsconfig.json :/components.json :/declarations.d.ts :/vercel.json; then
  echo "website unchanged since $base, skipping"
  exit 0
fi

echo "website changed or diff failed, building"
exit 1
