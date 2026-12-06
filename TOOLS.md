# TOOLS.md - Local Notes

Skills define _how_ tools work. This file is for _your_ specifics — the stuff that's unique to your setup.

## What Goes Here

Things like:

- Camera names and locations
- SSH hosts and aliases
- Preferred voices for TTS
- Speaker/room names
- Device nicknames
- Anything environment-specific

## Examples

```markdown
### Cameras

- living-room → Main area, 180° wide angle
- front-door → Entrance, motion-triggered

### SSH

- home-server → 192.168.1.100, user: admin

### TTS

- Preferred voice: "Nova" (warm, slightly British)
- Default speaker: Kitchen HomePod
```

## Why Separate?

Skills are shared. Your setup is yours. Keeping them apart means you can update skills without losing your notes, and share skills without leaking your infrastructure.

---

Add whatever helps you do your job. This is your cheat sheet.

## TypeScript Best Practices (Next.js Strict Mode)

When writing TypeScript code for this project:

1. **Always define interfaces** for database query results before using them
2. **Use explicit types** for all `.map()`, `.filter()`, `.forEach()` callback parameters  
3. **Type Supabase queries** with `.returns<Interface[]>()`
4. **Test build locally** with `npm run build` before pushing to catch type errors

### Example Pattern

```typescript
// Define interfaces at top of file
interface ContactAssociation {
  association_id: string;
}

// Type the query result
const { data } = await supabase
  .from("table")
  .select("field")
  .returns<ContactAssociation[]>();

// Explicit types for callbacks
const ids = data.map((item: ContactAssociation) => item.field);
```

## Project Repositories

**Speaker InterACT** (This Project)
- Path: `/root/.openclaw/workspace/speaker-impact-engine`
- Repo: `https://github.com/True-Products-Network/Speaker-InterACT.git`
- Stack: Next.js 15, Supabase, Tailwind, shadcn/ui
- Primary focus: Speaker survey platform with AI lead scoring, GHL integration, commercial decision routing
- **New:** Plans & Limits system (Free/Starter/Pro/Enterprise), Stripe billing, admin platform

**Other Repos (DO NOT PUSH HERE unless explicitly asked):**
- `Property-Management-Portal` → Property Management project
- `leadprospectrr-training` → Training Hub project
- `referee-fixtures` → Referee Fixtures project
- `focus-calendar` → Focus Calendar project

**Always verify current directory before committing:**
```bash
pwd && git remote -v
```

## Talkadot Development Notes

### Database Migrations Location
- `supabase/migrations/` — all schema changes go here
- Naming: `YYYYMMDD_description.sql`
- Always include down migration where possible

### Key Files
- `lib/ai-scoring.ts` — OpenAI-powered lead scoring with evidence extraction
- `lib/ghl-router.ts` — GHL integration (contact upsert, opportunity sync, tags)
- `lib/plans.ts` — Plan entitlements engine, limit checks, usage tracking
- `app/api/ai/process-response` — Single response analysis pipeline
- `app/api/ai/batch-process` — Batch processing for historical data
- `app/api/opportunities/[id]/route` — Route opportunity to GHL
- `app/api/admin/` — Admin APIs (accounts, users, plans, invite-user)
- `app/(app)/decisions/` — Commercial Decisions Center
- `app/(app)/speakers/[id]/offers` — Speaker offer configuration
- `app/(app)/dashboard/` — V3.1 dashboard with four pillars
- `app/(app)/admin/` — Admin dashboard, plan management, user management
- `app/(app)/settings/billing/` — Subscription management with Stripe

### Environment Variables
- `OPENAI_API_KEY` — Required for AI scoring
- `GHL_API_KEY` — Required for GHL integration
- `NEXT_PUBLIC_SUPABASE_URL` / `NEXT_PUBLIC_SUPABASE_ANON_KEY` — Supabase
- `SUPABASE_SERVICE_ROLE_KEY` — Admin operations

### Build Checklist Before Push
1. `npm run build` — must pass with zero TypeScript errors
2. Check for debug `console.log` statements in:
   - `lib/ghl-router.ts`
   - `lib/ai-scoring.ts`
   - `lib/plans.ts`
   - Pipeline/stage fetch code
   - Offer config UI
   - Admin API routes
3. Verify no `any` types added
4. Confirm correct repo: `git remote -v`

### Testing Phase Rules (Dec 6, 2026)
- **Only testing fixes allowed** — no new features
- **New features go to future enhancement log** for post-launch
- **Critical bug criteria:** data loss, security, broken core flow, duplicate records
- **RLS is common culprit:** if update/delete silently fails, try `createAdminClient()`
- **Always verify `ai_processed` flag** after AI processing to prevent duplicates

## Related

- [Agent workspace](/concepts/agent-workspace)
