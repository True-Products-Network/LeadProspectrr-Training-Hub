---
name: talkadot-help-system
description: Build, extend, and maintain the Speaker Interact / Talkadot contextual help system. Use when the user asks about help articles, guided tours, onboarding checklists, AI help assistant, help center pages, help analytics, or any help module feature. Covers the full help stack — contextual slide-out panel, admin CRUD, public help center, guided tours, onboarding checklist, AI RAG chat, and analytics dashboard.
---

# Talkadot Help System

## Overview

The help system is a multi-layered contextual support layer embedded throughout the Speaker Interact platform. It consists of:

1. **Contextual Help Panel** — Slide-out panel on every page with section tabs
2. **Help Center** — Public `/help` with search, categories, articles, quick links
3. **Admin Interface** — `/admin/help` for managing articles, categories, tours, analytics
4. **Guided Tours** — Interactive step-by-step walkthroughs fetched from database
5. **Onboarding Checklist** — 8-item progress tracker with auto-detection
6. **AI Help Assistant** — RAG-based chat using OpenAI embeddings
7. **Analytics Dashboard** — Views, searches, tour completions, daily activity

## Architecture

### Database Tables

| Table | Purpose |
|-------|---------|
| `help_categories` | Article categories (Getting Started, Events, etc.) |
| `help_articles` | Help content with embeddings for AI search |
| `help_page_associations` | Links articles to specific pages/sections |
| `help_tours` | Guided tour definitions (steps stored as JSONB) |
| `user_onboarding_progress` | Per-user checklist completion state |
| `help_analytics` | Event tracking (views, searches, tour completions) |

### Key Files

| File | Purpose |
|------|---------|
| `components/help-panel.tsx` | Contextual slide-out panel |
| `components/ai-help-chat.tsx` | AI assistant chat widget |
| `components/guided-tour.tsx` | Tour launcher + step renderer |
| `components/onboarding-checklist.tsx` | 8-item onboarding tracker |
| `lib/ai-help-assistant.ts` | OpenAI embedding + RAG logic |
| `app/(app)/help/page.tsx` | Public help center |
| `app/(app)/admin/help/page.tsx` | Admin article/tour/category management |
| `app/(app)/admin/help/analytics/page.tsx` | Analytics dashboard |

### API Routes

| Route | Method | Purpose |
|-------|--------|---------|
| `/api/help/articles` | GET | List articles for current page |
| `/api/help/search` | GET | Search articles by query |
| `/api/help/assistant` | POST | AI chat with RAG |
| `/api/help/tours` | GET | List available tours |
| `/api/onboarding/progress` | GET/POST | Checklist state |
| `/api/help/admin/articles` | GET/POST | Admin article CRUD |
| `/api/help/admin/articles/[id]` | PATCH/DELETE | Admin article update/delete |
| `/api/help/admin/articles/[id]/associations` | POST | Link article to pages |
| `/api/help/admin/categories` | GET/POST | Admin category CRUD |
| `/api/help/admin/tours` | GET/POST | Admin tour CRUD |
| `/api/help/admin/tours/[id]` | PATCH/DELETE | Admin tour update/delete |
| `/api/help/admin/analytics` | GET | Analytics data |
| `/api/help/admin/generate-embeddings` | POST | Generate OpenAI embeddings |

## Development Workflows

### Adding a New Help Article

1. Create article in admin: `/admin/help` → Articles tab → New Article
2. Fill title, slug, content, category, status
3. Add page associations (which pages it appears on)
4. Generate embeddings: Click "Generate Embeddings" button (purple, top-right)
5. Verify in contextual panel: Navigate to associated page, open Help panel

### Adding a New Guided Tour

1. Admin: `/admin/help` → Tours tab → New Tour
2. Fill name, description, target pages, priority
3. Build steps with target selectors, titles, content, positions
4. Test: Navigate to target page, launch tour from Help → Tours
5. Verify completion tracking in analytics

### Modifying Onboarding Checklist

Edit `components/onboarding-checklist.tsx`:
- `CHECKLIST_ITEMS` array defines the 8 items
- Each item: `id`, `label`, `description`, `icon`, `href`, optional `autoDetect`
- Auto-detection functions check if item is already complete
- Progress syncs to `user_onboarding_progress` table
- Trophy celebration on 100% completion

### AI Assistant Changes

Edit `lib/ai-help-assistant.ts`:
- Embedding generation uses `text-embedding-3-small`
- RAG query: embed question → cosine similarity search → GPT-4 answer
- Answers only from approved documentation (no hallucination)
- Sources shown with relevance scores

## Common Tasks

### Regenerate All Embeddings

Click "Generate Embeddings" in admin header, or POST to `/api/help/admin/generate-embeddings`.

### Add New Tour Step Target

Use `data-tour="identifier"` attributes on page elements. Tour steps reference these selectors.

### Update Help Center Quick Links

Edit `app/(app)/help/quick-links.tsx` — add/remove links to main pages.

### Check Analytics

Visit `/admin/help/analytics` for views, searches, tour completions, daily activity charts.

## Migration Files

| File | Purpose |
|------|---------|
| `20241201_add_help_article_embedding.sql` | Adds `embedding` column (pgvector) |
| `20241201_seed_help_content.sql` | Seeds 14 articles + 12 categories |
| `20241201_seed_help_tours.sql` | Seeds 11 guided tours |
| `20241201_fix_help_rls.sql` | RLS policies for admin access |

## References

- **Database Schema**: See `references/help-schema.md` for full table definitions
- **Tour Step Format**: See `references/tour-format.md` for JSONB step structure
- **AI Assistant Prompts**: See `references/ai-prompts.md` for RAG system prompts
