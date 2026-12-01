# Issues Log — Speaker Interact / Talkadot

## Purpose
Track recurring issues and their fixes so we don't solve the same problem twice.

---

## Issue #1: RLS Policy — `user_accounts` table doesn't exist
**First seen:** 2026-12-01  
**Symptom:** SQL migration fails with `ERROR: 42P01: relation "user_accounts" does not exist`  
**Root cause:** RLS policy tried to join `user_accounts` table which doesn't exist in this schema. Auth uses JWT `account_id` claim instead.  
**Fix:** Use `(auth.jwt() ->> 'account_id')::UUID` for account-based RLS policies.  
**Files affected:** `supabase/migrations/20241201_interchangeable_surveys.sql`  
**Prevention:** Always check existing RLS policy patterns in `supabase/schema.sql` before writing new ones.

---

## Issue #2: Speaker lookup — `user_id` column doesn't exist on `speakers`
**First seen:** 2026-12-01  
**Symptom:** Console error: `column speakers.user_id does not exist`  
**Root cause:** Code used `.eq("user_id", session.user.id)` but the column is `owner_user_id`.  
**Fix:** Use `.eq("owner_user_id", session.user.id)` instead.  
**Files affected:** `app/(app)/events/[id]/_components/event-surveys.tsx`  
**Prevention:** Always verify column names with `grep -A 20 "CREATE TABLE speakers" supabase/schema.sql` before querying.

---

## Issue #3: RLS blocking inserts in API routes
**First seen:** 2026-12-01  
**Symptom:** API returns `42501: new row violates row-level security policy`  
**Root cause:** Server-side Supabase client uses anon key with cookies; JWT may not contain `account_id` claim needed for RLS.  
**Fix:** Use `createServiceClient()` (service role key) for inserts/updates in API routes after user is authenticated.  
**Files affected:** `app/api/events/[id]/surveys/route.ts`  
**Prevention:** For API routes that write to RLS-protected tables, use service client pattern:
```typescript
import { createServerClient, createServiceClient } from "@/lib/supabase-server"
// ... authenticate with createServerClient ...
const serviceClient = createServiceClient()
await serviceClient.from("table").insert({...})
```

---

## Issue #4: Server Component with Client Component props
**First seen:** 2026-12-01  
**Symptom:** Build error: `Event handlers cannot be passed to Client Component props`  
**Root cause:** `onClick` handlers on `<Link>` components inside a Server Component.  
**Fix:** Extract interactive elements to a separate `"use client"` component.  
**Files affected:** `app/(app)/help/page.tsx` → created `quick-links.tsx`  
**Prevention:** Any element with `onClick`, `useState`, `useEffect`, etc. must be in a Client Component.

---

## Issue #5: Missing imports after refactoring
**First seen:** 2026-12-01  
**Symptom:** Build error: `Cannot find name 'BarChart3'`  
**Root cause:** Moved quick links to a separate component but left a `pageIcons` object referencing removed imports.  
**Fix:** Remove unused code when refactoring.  
**Files affected:** `app/(app)/help/page.tsx`  
**Prevention:** After refactoring, always run `npm run build` before committing.

---

## Issue #6: Duplicate wrapper divs in components
**First seen:** 2026-12-01  
**Symptom:** Layout issues — nested white boxes with double borders  
**Root cause:** Child component had same wrapper styles as parent (`bg-white rounded-lg border`).  
**Fix:** Remove wrapper from child component, let parent handle layout.  
**Files affected:** `app/(app)/help/help-search.tsx`  
**Prevention:** Check component hierarchy before adding wrapper divs.

---

## Issue #7: Survey question type mismatch
**First seen:** 2026-12-01  
**Symptom:** Multi-select questions show as single text input  
**Root cause:** Survey builder stores type as `multi_select` (with underscore) but display code checked for `multiselect` (no underscore).  
**Fix:** Add both cases to switch statement: `case "multiselect": case "multi_select":`  
**Files affected:** `app/s/[code]/page.tsx`  
**Prevention:** When adding new question types, check both the builder and display code for consistency.

---

## Issue #8: Tour auto-start broken after navigation
**First seen:** 2026-12-01  
**Symptom:** Clicking tour button navigates to page but tour doesn't start  
**Root cause:** `useEffect` with empty dependency array `[]` only runs on mount, not after client-side navigation.  
**Fix:** Add polling interval to check for `pending_tour` in sessionStorage after navigation.  
**Files affected:** `components/guided-tour.tsx`  
**Prevention:** For Next.js client-side navigation, use route change listeners or polling for cross-page state.

---

## Issue #9: TypeScript — params as Promise in Next.js 15+
**First seen:** 2026-12-01  
**Symptom:** Build error about params type  
**Root cause:** Next.js 15+ changed `params` to `Promise<{ id: string }>` in route handlers.  
**Fix:** Use `const { id } = await params` instead of direct access.  
**Files affected:** Multiple API routes  
**Prevention:** Check Next.js version in package.json before writing route handlers.

---

## How to Use This Log
1. **Before fixing a new issue:** Search this file for matching symptoms
2. **After fixing:** Add a new entry with root cause and prevention
3. **Before writing RLS policies:** Check Issue #1
4. **Before querying speakers table:** Check Issue #2
5. **Before writing API routes:** Check Issue #3

---

*Last updated: 2026-12-01*
