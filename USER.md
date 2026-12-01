# USER.md - About Your Human

_Learn about the person you're helping. Update this as you go._

- **Name:** Nigel Lear
- **What to call them:** Nigel
- **Pronouns:** _(optional)_
- **Timezone:** Central Time (UTC-5/CDT)
- **Notes:** Working on Property Management Portal (True Products Network). Has multiple products/repos - need to confirm correct one before pushing.

## Context

**Active Projects:**
- **Property Management Portal** (Primary focus) - Multi-tenant platform with GHL integration
- **LeadProspectrr Training Hub** (Weekly lesson production - Modules 13-23 complete)
- **Referee Fixtures Hub** (NEW - iCal feed integration, source connections, fixture calendar)
- Speaker Impact Engine / Talkadot (separate repo)
- Focus Calendar (separate repo)

**What they care about:**
- Clean, functional UI with proper status indicators (badges, buttons)
- User management that actually shows users (not contacts)
- GHL integration working smoothly with clear connection states
- TypeScript - no implicit 'any' types, build must pass
- Correct repo targeting - has been burned by pushes to wrong repo before
- Training Hub lessons with proper SQL formatting and randomized quiz answers

**Bug List / Fix Later:**
- Settings billing page: pricing is hardcoded in component (`app/(app)/settings/billing/page.tsx`), not database-driven or env-configurable. Need to make plans/pricing dynamic.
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
- Clean up debug logging from pipeline/stage fetch and offer config UI
- Clean up debug logging from GHL router (lib/ghl-router.ts) and opportunity route API

**What annoys them:**
- UI elements covering text (like search icons over letters)
- Pages not showing data when they should
- Pushes to wrong repositories
- Half-baked features that don't work end-to-end
- SQL files that are too large to load in one go

**Training Hub Lesson Production Notes:**
- **Module count is now 25 complete** (as of Nov 17, 2026)
- **Lesson counts vary by module** (6-9 lessons) based on content depth, not fixed numbers
- **All slugs use module prefix** (m22-, m23-) to prevent unique constraint conflicts
- Module 13 completed: Custom Fields vs Custom Values (7 lessons, 21 quizzes)
- Module 14 completed: Documents and Contracts (6 lessons, 18 quizzes)
- Module 15 completed: Reviews and Reputation Management (6 lessons, 18 quizzes)
- Module 16 completed: Social Media Planner (6 lessons, 18 quizzes)
- Module 17 completed: Follow-Up That Works (6 lessons, 18 quizzes)
- Module 18 completed: Events (6 lessons, 18 quizzes)
- Module 19 completed: Your First Online Store (6 lessons, 18 quizzes)
- Module 20 completed: Build a Lead Magnet That Generates New Prospects (8 lessons, 24 quizzes) - Nov 17, 2026
- Module 21 completed: Turn One Booking into the Next Three (7 lessons, 21 quizzes) - Nov 17, 2026
- Module 22 completed: Turn a Speaking Engagement into New Business (9 lessons, 27 quizzes) - Nov 17, 2026
- Module 23 completed: Fill a Workshop or Webinar and Follow Up Automatically (8 lessons, 24 quizzes) - Nov 17, 2026
- Module 24 completed: Create and Sell Your First Training Programme (8 lessons, 24 quizzes) - Nov 17, 2026
- Module 25 completed: Build a Discovery Call Booking System (12 lessons, 36 quizzes) - Nov 17, 2026
- Use course-content-creator skill for proper SQL formatting
- **IMPORTANT:** Randomize quiz answer positions - don't always put correct answer in same position
- Lessons created weekly (once per week)
- Each lesson needs: Learning Goal, Content sections, Key Point, Action Steps, Quizzes
- **Lesson and quiz counts are determined by module requirements, not fixed numbers**
- Migration should clean up existing data before inserting fresh content
- **GitHub Push Pattern:** Files go to `leadprospectrr-training/skills/course-content-creator/` in LeadProspectrr-Training-Hub repo
- **Load Splitting:** Split into 2 SQL files per module for easier database insertion (split point varies by module size)
- **Slug Naming:** Use module prefix (e.g., m22-, m23-) on all lesson slugs to avoid unique constraint conflicts with existing lessons across modules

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
- **Status:** V3.1 feature-complete, awaiting UI polish and any bug fixes

**Recent Work (Dec 4, 2026) - Speaker Impact Engine / Talkadot Lead Scoring Proposal:**
- **Brainstormed and documented comprehensive Lead Scoring V2 system**
- Created `PROPOSAL_LEAD_SCORING_V2.md` with full technical brief
- **5-Layer Scoring Model:** Explicit Intent (40pts) + Profile Quality (25pts) + Engagement Depth (20pts) + Company/Role Fit (10pts) + Behavioral Signals (5pts)
- **Key features proposed:** AI sentiment analysis, company intelligence lookup, behavioral tracking (link sharing, QR timing), lead decay over time
- **GHL Integration:** Auto-sync hot/warm leads with tags, trigger workflows
- **5 new survey questions:** booking interest, timeline, budget, follow-up preference, event type
- **Cost estimate:** ~$70-150/month (OpenAI + Clearbit APIs)
- **Timeline:** 8 weeks across 5 phases (Foundation → Intelligence → AI → GHL → Optimization)
- **Status:** Awaiting approval before implementation
- **File:** `PROPOSAL_LEAD_SCORING_V2.md` pushed to Talkadot repo `main`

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

**Recent Work (Nov 18, 2026) - ProductDyno Migration Planning:**
- **Decision:** Keep Training Hub modules 1-20 as free tier, build module 21+ in ProductDyno for paid tier
- **Rationale:** ProductDyno has native payments, LMS features (quizzes, progress tracking, certificates), GHL integration, and video hosting
- **Module 21 Export:** Extracted HTML content from SQL files for all 7 lessons
  - Created full HTML files with Tailwind CDN wrapper
  - Created inner content files (no wrapper) for ProductDyno code blocks
  - Exported 18 quiz questions to JSON and plain text
  - Added README with setup instructions
  - **Location:** `leadprospectrr-training/supabase/EXPORT/`
  - **Commit:** `9db82861` pushed to `LeadProspectrr-Training-Hub` on `main`
- **CSS Issue Identified:** ProductDyno's default CSS conflicts with Tailwind — fonts look wrong, characters butting together, spacing off
  - **Next Step:** Add CSS reset to ProductDyno Custom Code to override platform defaults
  - **Test:** Add `font-family`, `line-height`, `box-sizing` resets and verify rendering
- **Architecture:** Free content in Training Hub → GHL lead nurture → ProductDyno checkout → paid course delivery → webhooks back to GHL for tagging/automation

**Recent Work (Nov 17, 2026) - Training Hub Modules 20-25:**
- **Module 20:** Build a Lead Magnet That Generates New Prospects - 8 lessons, 24 quizzes, pushed to LeadProspectrr-Training-Hub
- **Module 21:** Turn One Booking into the Next Three - 7 lessons, 21 quizzes, pushed to LeadProspectrr-Training-Hub
- **Module 22:** Turn a Speaking Engagement into New Business - 9 lessons, 27 quizzes, pushed to LeadProspectrr-Training-Hub
- **Module 23:** Fill a Workshop or Webinar and Follow Up Automatically - 8 lessons, 24 quizzes, pushed to LeadProspectrr-Training-Hub
- **Module 24:** Create and Sell Your First Training Programme - 8 lessons, 24 quizzes, pushed to LeadProspectrr-Training-Hub
- **Module 25:** Build a Discovery Call Booking System - 12 lessons, 36 quizzes, pushed to LeadProspectrr-Training-Hub
- **Critical Fix:** Added module prefix to slugs (m22-, m23-) to avoid `lessons_slug_key` unique constraint violations
- **Pattern:** Modules now use variable lesson counts (6-9 lessons) based on content requirements, not fixed numbers

**Recent Work (Sept 14-16, 2026) - Referee Fixtures Hub:**
- Fixed PostgreSQL reserved keyword: `limit` → `limit_value` in schema
- Built iCalendar parser (`src/lib/ical-parser.ts`) handling webcal://, https://, TZID, VALUE=DATE
- Created real database-backed Sources page with CRUD (no mock data)
- Added API routes: `/api/sources` (GET/POST/PATCH/DELETE), `/api/sources/sync`, `/api/test-feed`
- Source connections store feed URLs, sync status, last check, record counts
- Build passes, pushed to `main` on `True-Products-Network/referee-fixtures`
- **FIXED:** Source definitions loading - added RLS policy `source_definitions_read` and inserted user record into `users` table with `tenant_id`
- **IN PROGRESS:** Add Source Connection form submits but returns 400 Bad Request - need to verify `tenant_id` is set on user record
  - Debug shows `definitionsCount: 7` (good) but `sourcesCount: 0`
  - Error likely: "User has no tenant_id assigned" 
  - **NEXT STEP:** Run SQL: `UPDATE users SET tenant_id = '00000000-0000-0000-0000-000000000001' WHERE id = 'eadc7518-0177-4755-91ae-968a5f1569d4';`
- **NEXT:** Fixture display/calendar view — show parsed fixtures in calendar/list format
- **Vercel env vars needed:** `NEXT_PUBLIC_SUPABASE_URL`, `NEXT_PUBLIC_SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`

**Recent Work (Aug 5-10, 2026):**
- **Module 14: Documents and Contracts** - Generated SQL with 6 lessons, 18 quizzes (Sept 7, 2026)
- **Module 15: Reviews and Reputation Management** - Generated SQL with 6 lessons, 18 quizzes (Sept 7, 2026)
- **Module 16: Social Media Planner** - Generated SQL with 6 lessons, 18 quizzes (Sept 7, 2026)
- All modules pushed to LeadProspectrr-Training-Hub repo
- SQL split into 2 loads per module for easier database insertion
- Quiz answer positions randomized across all lessons
- **Dropdown System Overhaul**: Made all dropdowns tenant-specific with proper database constraints
  - Inspection dropdowns: Type (12), Status (6), Overall Result (5)
  - Approval dropdowns: Type (10) including vendor_selection
  - All dropdowns now isolated per tenant for true multi-tenancy
- **Contact Roles Refactor**: Moved from join table to JSON array in contacts table
  - Added Board Position and Status fields
  - Dynamic dropdown loading for all contact fields
- **GHL Integration**: Added Tested badge, blue Test Connection button, red Disconnect button
- **User Management**: Fixed to show actual users from users table (not contacts), added Role column
- **Association Management**: Full CRUD with all fields (fiscal year, tax ID, financial platform, etc.)
- **Maintenance Requests**: Working property links, vendor assignment, cost tracking, escalation
- **Menu System**: Admin users see both Portfolio and Dashboard
- **People Tab**: Renamed from Contacts, shows role badges
- **Database**: Added property_count and unit_count columns to associations table
- **All features now live on Property-Management-Portal repo**

---

The more you know, the better you can help. But remember — you're learning about a person, not building a dossier. Respect the difference.

## Related

- [Agent workspace](/concepts/agent-workspace)
