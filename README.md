# APON BHUMI PROPERTIES

A fresh Next.js 16 + React 19 + TypeScript enterprise real-estate platform foundation for Khulna, Bangladesh. It contains a bilingual public website, a hidden Owner Console, Supabase/PostgreSQL schema and RLS migration, owner TOTP MFA flow, property/content/media management modules, a public inquiry form (no customer account or login), Owner-only management, land tools, map integration points and Bengali deployment guides.

> **Important:** This is a source-code project and integration-ready foundation, not a fully configured live production service. You must create and configure your own Supabase, Cloudinary, map-tile, email and hosting accounts. Several advanced integrations are intentionally marked pending until official API access/credentials are provided. Do not use sample data as real property evidence.

## Requirements

- Node.js 22 LTS recommended (Node.js 20.9+ minimum for Next.js 16)
- npm 10+
- A Supabase project for persistent data and Owner authentication
- Cloudinary account for public image/video uploads
- A licensed MapLibre tile/style provider for in-page maps

## Quick start (Windows)

1. Extract the ZIP.
2. Install Node.js if not already installed.
3. Copy `.env.example` to `.env.local` and fill the required values.
4. Open a terminal in this folder and run `npm install`.
5. Run `npm run dev`.
6. Open `http://localhost:3000`.

You can use `start_windows.bat` as a shortcut after Node.js is installed. On macOS/Linux, use `./start.sh`.

## Supabase setup

1. Create a project at <https://supabase.com/dashboard>.
2. Copy the project URL and publishable key into `.env.local`.
3. Add the server-only Supabase secret key as `SUPABASE_SECRET_KEY` (or the legacy service-role key as `SUPABASE_SERVICE_ROLE_KEY`). Never prefix a secret with `NEXT_PUBLIC_`.
4. Run `supabase/migrations/0001_enterprise_platform.sql` in Supabase SQL Editor, or use Supabase CLI migrations.
5. Enable Email/Password sign-in and TOTP MFA in Supabase Auth.
6. Create the Owner's Auth user yourself in Supabase Dashboard. There is no public Owner sign-up form.
7. Follow `docs/OWNER_SETUP_BN.md` to promote exactly one profile to `super_owner` and enrol MFA.

## Customer inquiry (no customer login)

Public visitors do not create accounts and do not sign in. They submit their name, a phone number or email (at least one required), and a message. Submissions are stored in the Owner-only `leads` table and are visible in Owner Console → Inquiries & Leads.

## Routes

- Public website: `/`
- Properties: `/properties`
- Flats & Apartments: `/flats`
- Land information: `/land-services`
- News: `/news`
- YouTube Video Center: `/videos/youtube`
- Facebook Video Center: `/videos/facebook`
- Owner login: `/owner-console`
- Owner dashboard: `/owner-console/dashboard`
- Owner security setup: `/owner-console/security-setup`
- Health check: `/api/health`

The Owner access link is a small, low-visibility `D` mark in the public-site footer. The route is also documented here; hiding a URL is not a security control. Authorization is enforced again on the server and in PostgreSQL RLS.

## Scripts

- `npm run dev` — development server
- `npm run build` — production build
- `npm run start` — production server
- `npm run lint` — ESLint
- `npm run typecheck` — TypeScript check

## Documents

- `docs/OWNER_SETUP_BN.md` — Owner account, MFA and recovery setup
- `docs/FREE_HOSTING_SETUP_BN.md` — Free Netlify/Supabase/Cloudinary deployment guide
- `docs/COMPANY_PROFILE_BN.md` — Company and leadership profile
- `docs/ADMIN_MANUAL_BN.md` — Bangla Admin Panel guide
- `docs/DOMAIN_HOSTING_BN.md` — domain, DNS and hosting guide
- `docs/FEATURE_STATUS_BN.md` — implemented vs pending feature matrix
- `docs/INTEGRATIONS_BN.md` — Cloudinary, maps, RSS, social and email integration
- `docs/PROJECT_ARCHITECTURE_BN.md` — project structure and database map
- `docs/PRODUCTION_CHECKLIST_BN.md` — release and security checklist
- `docs/API_STATUS_BN.md` — API route list and caveats

## Security

- Do not reuse passwords previously sent in chat. Treat them as exposed and rotate them.
- Never put passwords, recovery codes, service-role keys, Cloudinary API secrets or provider tokens in source code, prompts, README files, Git or a public ZIP.
- Owner access requires email/password plus TOTP MFA (AAL2). Passkey integration is experimental and optional; do not rely on it as the only factor until your deployed Supabase project and browser domain have been tested.
- Production rate limiting needs Upstash Redis. The local in-memory fallback is for development only.
- Do not upload title deeds, NID documents or private client files to public media storage.

## Current test status

The TypeScript/TSX files passed a syntax-transpilation check in the build environment. A full `npm install`, Next.js production build, Supabase migration execution, browser end-to-end test and live integration test have **not** been completed in this environment. Complete those checks in your own configured environment before using this for real business operations.


## বাংলা সেটআপ গাইড
- সবচেয়ে সহজ গাইড: `সহজে_ব্যবহার_করুন_BN.txt`
- শুরু করুন: `APON_BHUMI_START_HERE_BN.txt`
- ফ্রি Hosting: `docs/FREE_HOSTING_SETUP_BN.md`
- Owner setup: `docs/OWNER_SETUP_BN.md`
- Admin Manual: `docs/ADMIN_MANUAL_BN.md`
