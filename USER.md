# USER.md - About Your Human

_Learn about the person you're helping. Update this as you go._

- **Name:** Nigel Lear
- **What to call them:** Nigel
- **Pronouns:** _(optional)_
- **Timezone:** Central Time (UTC-5/CDT)
- **Notes:** Working on Property Management Portal (True Products Network). Has multiple products/repos - need to confirm correct one before pushing.

## Context

**This Project: Speaker InterACT**
- Repo: `Speaker-InterACT` (formerly Talkadot / speaker-impact-engine)
- Stack: Next.js 15, Supabase, Tailwind, shadcn/ui
- Primary focus: Speaker survey platform with AI lead scoring, GHL integration, commercial decision routing

**Other Projects (not this repo):**
- Property Management Portal (separate repo)
- LeadProspectrr Training Hub (separate repo)
- Referee Fixtures Hub (separate repo)
- Focus Calendar (separate repo)

**What they care about:**
- Clean, functional UI with proper status indicators (badges, buttons)
- GHL integration working smoothly with clear connection states
- TypeScript - no implicit 'any' types, build must pass
- Correct repo targeting - has been burned by pushes to wrong repo before
- AI scoring that is conservative (praise != commercial intent)
- Mobile-responsive tables and layouts

**Bug List / Fix Later:**
- Settings security page: completely static/mock UI (`app/(app)/settings/security/page.tsx`). Password change, 2FA, and session management are all non-functional. Need to wire up to actual auth APIs.
- AI Engine Settings: Google AI provider is listed but not wired up. Need to implement Gemini Pro/Ultra integration (API route, model support, etc.).
- Clean up debug logging from pipeline/stage fetch and offer config UI
- Clean up debug logging from GHL router (lib/ghl-router.ts) and opportunity route API
- Help Module: Test all admin CRUD operations (articles, tours, categories)
- Help Module: Verify Help Center shows articles correctly on all pages
- Help Module: Test AI Help Assistant search with embeddings
- Help Module: Test guided tours launch and complete properly
- Help Module: Verify analytics tracks views, searches, tour completions
- Help Module: Remove debug endpoints (`/api/help/admin/debug`, `/api/help/admin/debug-auth`) before production
- Document: Survey versioning workflow (save → unpublish → publish for changes to show)
- Testimonials not saving from survey — need to debug further
- **Admin User Management:** Delete user needs cascade handling (currently may fail due to FK constraints)
- **Plan Limits:** Need to verify cron job for monthly reset is scheduled in production
- **Billing:** Stripe webhook handling for subscription cancellations/downgrades

**What annoys them:**
- UI elements covering text (like search icons over letters)
- Pages not showing data when they should
- Pushes to wrong repositories
- Half-baked features that don't work end-to-end
- Debug logging left in production code

**Recent Work (Dec 3, 2026) - GHL Polling, Event Auto-Status, Survey Fixes:**
- **GHL Polling System:** Replaced webhooks with polling-based sync (hourly cron + manual sync button). Only polls opportunities we created (`ghl_opportunity_id IS NOT NULL`). Old webhook endpoint returns 410 Gone.
- **Automatic Event Status:** Daily cron at 6am CT transitions events: scheduled→active (when starts_at arrives), active→closed (when ends_at passes). Manual "Update Status" button on event detail page.
- **Survey Preview Fixed:** Standalone survey QR codes now work without requiring an event. Public RLS policies added for all survey-flow tables.
- **Contact Form Validation:** Phone auto-formats to `(XXX) XXX-XXXX`, email validates format, Next button disabled until valid.
- **Resource System:** All resource types use external URLs only (no Supabase Storage). Resource URL passed to GHL as `si_resource_url` custom field.
- **Clone Survey Fixed:** Version number conflicts resolved with `ROW_NUMBER()`, RLS bypass using `createServiceClient()`.
- **Question Types Overhaul:** NPS, scale, rating/stars, yes/no, single/multi select, date, phone, email all rendering correctly.
- **Response Badge Colors:** `priority_booking_lead` now green, only `Hot Leads` remain red.
- **Onboarding Checklist:** Reordered with "Create/Add Resource" step added.
- **Mobile UX:** Floating helpers moved to hamburger menu, AI Assistant modal sizing fixed, onboarding auto-closes on click.
- **Cron Schedules:** GHL sync hourly, event status daily at 6am CT.
- **Commits:** `ff0b929` through `5cc76e5` on `main`

**Recent Work (Dec 6, 2026) - Testing Phase Fixes:**
- **Status:** Development complete, entered testing phase. Only testing fixes allowed; new features go to future enhancement log.
- **AI Analysis Duplication Bug (CRITICAL - FIXED):** Root cause was RLS policy blocking `ai_processed` flag update. Fixed by using `createAdminClient()` (service role) to bypass RLS in `/api/ai/process-response/route.ts`.
- **Lead Deletion (FIXED):** Added delete button to Event Leads page with confirmation dialog. Uses client-side `fetch` + `router.refresh()`. Also deletes related `commercial_opportunities` record.
- **Debug Logging Cleanup:** Removed 106 lines of debug `console.log`/`warn` from 20 files. Build passes clean.
- **Database Cleanup:** Removed duplicate `platform_admin` role, orphaned user `bfeb6c19`, duplicate speaker `763ef71e-...` (was breaking `.single()` queries).
- **GHL Polling Fix:** Changed `locationId` → `location_id` in query params.
- **Survey Question Type Persistence (FIXED):** `handleSaveQuestions` was missing `question_type` in the update. Fixed and corrected existing URL question saved as `'scale'`.
- **AI Analysis Null Enum Handling:** Added string `"null"` checks for `opportunity_type`, `intent_stage`, `confidence_level`, `timeline`, `authority_level` in AI response parsing.
- **Event Leads Search (FIXED):** Search bar was non-functional (static input only). Added form submission, client-side filtering across name/email/company/job/phone, preserves existing filters.
- **Survey Custom Questions Display (FIXED):** Schema normalization was overwriting database `question_id` with frontend `key`. Fixed to preserve both `id` (DB UUID) and `key` (frontend key) so `response_answers` properly link to `survey_questions`.
- **Commits:** `02864ae` through `43cd939` on `main`

**Recent Work (Dec 5, 2026) - Plans, Limits & Billing + Admin Platform:**
- **Phase 1 Plans & Limits:** Full plan system with 4 tiers (Free/Starter/Pro/Enterprise), entitlements engine, usage tracking
- **Plan Entitlements:** Response limits, AI analysis limits, GHL sync limits, event limits, user limits per plan
- **Billing Integration:** Stripe checkout, subscription management, usage warnings, grandfathering support
- **Event Archiving:** Automatic archive when event limits reached, restore functionality
- **Admin Dashboard:** `/admin` with real stats (accounts, users, events, responses, opportunities, plan distribution)
- **Admin Plan Management:** `/admin/plans` - change user plans without payment, plan badges, status filters
- **Admin User Management:** `/admin/users` - full CRUD for accounts and users, role editing modal, invite user with GHL webhook
- **Role System:** `user`/`admin`/`platform_admin` roles, server-side role checks bypassing RLS
- **GHL Invite Webhook:** Sends notification to GHL when inviting users (login URL, temp password, roles)
- **Response Limits:** Enforced at survey submission, soft warnings at 80%, hard stop at 100%
- **Cron Reset:** Monthly usage reset for all accounts
- **Commits:** `ad9f813` through `a9882f4` on `main`

**Recent Work (Dec 5, 2026) - Speaker Interact V3.1 All Phases Complete:**
- **Phase 0:** Production schema, 5 new tables, 11 enums, dashboard shell
- **Phase 1:** AI Intelligence Pilot - OpenAI analysis, 6-dimension scoring, review queue
- **Phase 2:** Commercial Questionnaire - conditional questions, offer config, extended survey
- **Phase 3:** Commercial Decisions + Outbound Routing - GHL tags, opportunity sync, evidence notes
- **Phase 4:** Dashboard + Decision Center - real stats, action queue, drill-down metrics
- **Notifications Webhook:** Added `fullSpeakerName` and `phoneNumber` to payload (Dec 5)
- **GHL Pipeline/Stage Selection:** Built pipeline/stage dropdowns in speaker offer config, queries GHL v2 API, validates config before routing
- **Mobile Responsiveness:** Fixed tables, filters, stats cards, headers across all main pages
- **Navigation Standardization:** Back arrows added to all main pages and sub-pages

**Recent Work (Dec 4, 2026) - Lead Scoring V2 Proposal:**
- Created `PROPOSAL_LEAD_SCORING_V2.md` with comprehensive technical brief
- **Status: SUPERSEDED by Commercial Intelligence V3.1 (Dec 2026)**
- V3.1 gap analysis confirms all core requirements covered
- External company enrichment, advanced predictive scoring remain on future roadmap
- No implementation required from V2 proposal

**Recent Work (Dec 1, 2026) - Help Module Complete:**
- **Contextual Help Panel:** Slide-out panel on every page with section tabs (Overview, Quick Start, Features, Best Practices, Troubleshooting, FAQ)
- **Admin Interface:** `/admin/help` for creating/editing articles, managing categories, page associations
- **Help Center:** `/help` with search, categories, quick links to all main pages
- **14 Initial Articles:** Covering Dashboard, Events, Surveys, Responses, Testimonials, Decisions, Speakers, Integrations, Settings, Getting Started
- **11 Interactive Guided Tours:** Getting Started, Event Creation, Survey Setup, Opportunities, Commercial Questionnaire, Testimonials, GHL Setup, Speaker Profile, Reports, QR Sharing, Opportunity Routing
- **Onboarding Checklist:** 8-item checklist with progress tracking, syncs to database, trophy celebration on completion
- **Analytics Dashboard:** `/admin/help/analytics` with views, searches, tour completions, daily activity
- **AI Help Assistant:** RAG-based chat using OpenAI embeddings, answers only from approved documentation, shows sources with relevance scores
- **Database Schema:** help_categories, help_articles, help_page_associations, help_tours, user_onboarding_progress, help_analytics tables
- **All pushed to Talkadot repo `main`**

**Recent Work (Dec 1, 2026) - Help Module Fixes & Hardening:**
- **Fixed Next.js 15 params type:** Updated route handlers to use `Promise<{ id: string }>` for dynamic routes
- **Fixed missing imports:** Added `BarChart3` to admin help page
- **Added embedding column migration:** `supabase/migrations/20241201_add_help_article_embedding.sql` for pgvector support
- **Refactored guided tours:** Removed hardcoded `TOURS` object from `guided-tour.tsx`, now fetches from database via `/api/help/tours`
- **Created tour seed SQL:** `supabase/migrations/20241201_seed_help_tours.sql` with all 11 tours (uses `gen_random_uuid()`)
- **Built admin tour management UI:** Added Tours tab to `/admin/help` with full CRUD, step builder, and tour editor modal
- **Added Generate Embeddings button:** Purple button in admin header calls `/api/help/admin/generate-embeddings` with progress feedback
- **Fixed RLS policies:** Updated to accept both `admin` and `platform_admin` roles
- **Fixed service client for role checks:** All admin APIs now use `createServiceClient()` to bypass RLS on roles/user_roles tables
- **Resolved duplicate user issue:** User `da581a7c...` (auth-linked) now has `platform_admin` role assigned correctly
- **Cleaned up duplicate tours:** Removed 11 duplicate tour records from double-seeding
- **Cleaned up duplicate articles:** Removed old article batch, re-seeded to exactly 14 articles with proper associations
- **Database state:** 14 articles, 11 tours, 12 categories, all page associations correct

**Recent Work (Nov 29, 2026) - Speaker Impact Engine / Talkadot Survey Fixes:**
- **Problem:** Survey submission failing with multiple schema/frontend mismatches
- **Root Cause:** Schema designed normalized (responses + response_answers + sessions) but frontend denormalizes all into single `responses` insert
- **Fixes Applied:**
  1. Added missing columns to `responses`: `survey_id`, `respondent_email`, `respondent_name`, `respondent_company`, `respondent_job_title`, `respondent_phone`, `overall_rating`, `nps_score`, `feedback_text`, `lead_score`, `lead_classification`
  2. Made nullable: `speaker_id`, `survey_version_id`, `session_id`, `started_at` (anonymous users don't have these)
  3. Fixed testimonials table: made `account_id`, `speaker_id`, `response_id` nullable
  4. Added RLS policies for anonymous INSERT/SELECT on responses and testimonials
  5. Updated frontend to include `survey_version_id` in submission
  6. Rewrote `/responses/[id]` detail page to show denormalized data (respondent info, ratings, feedback, testimonials, quality metrics)
- **Commit:** `65383eb` pushed to `Talkadot` repo on `main`
- **Still Needs:** Testimonials not saving from survey — need to debug further (improved error logging added)
- **SQL Files Created:** `fix-responses-all-nullable.sql`, `fix-testimonials-all.sql`, `fix-responses-rls-final.sql`

---

The more you know, the better you can help. But remember — you're learning about a person, not building a dossier. Respect the difference.

## Related

- [Agent workspace](/concepts/agent-workspace)
