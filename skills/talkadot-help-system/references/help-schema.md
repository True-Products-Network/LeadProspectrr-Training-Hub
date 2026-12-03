# Help System Database Schema

## help_categories

Stores article categories.

```sql
CREATE TABLE help_categories (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  description TEXT,
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

## help_articles

Stores help content with vector embeddings for AI search.

```sql
CREATE TABLE help_articles (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  title TEXT NOT NULL,
  slug TEXT UNIQUE NOT NULL,
  content TEXT NOT NULL,
  category_id UUID REFERENCES help_categories(id),
  status TEXT DEFAULT 'draft', -- draft, published, archived
  sort_order INTEGER DEFAULT 0,
  search_keywords TEXT[],
  embedding VECTOR(1536), -- OpenAI text-embedding-3-small
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

## help_page_associations

Links articles to specific pages and sections.

```sql
CREATE TABLE help_page_associations (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  article_id UUID REFERENCES help_articles(id) ON DELETE CASCADE,
  page_route TEXT NOT NULL, -- e.g., "/dashboard", "/events"
  section TEXT DEFAULT 'overview', -- overview, quick-start, features, best-practices, troubleshooting, faq
  sort_order INTEGER DEFAULT 0,
  created_at TIMESTAMPTZ DEFAULT now()
);
```

## help_tours

Stores guided tour definitions. Steps are JSONB array.

```sql
CREATE TABLE help_tours (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name TEXT NOT NULL,
  description TEXT,
  steps JSONB NOT NULL DEFAULT '[]',
  target_pages TEXT[], -- e.g., ["/dashboard", "/events"]
  status TEXT DEFAULT 'draft', -- draft, published, archived
  priority INTEGER DEFAULT 0, -- Higher = shown first
  created_at TIMESTAMPTZ DEFAULT now(),
  updated_at TIMESTAMPTZ DEFAULT now()
);
```

## user_onboarding_progress

Per-user checklist completion tracking.

```sql
CREATE TABLE user_onboarding_progress (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID REFERENCES auth.users(id) ON DELETE CASCADE,
  item_id TEXT NOT NULL, -- matches CHECKLIST_ITEMS.id
  completed BOOLEAN DEFAULT false,
  completed_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ DEFAULT now(),
  UNIQUE(user_id, item_id)
);
```

## help_analytics

Event tracking for help system usage.

```sql
CREATE TABLE help_analytics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  event_type TEXT NOT NULL, -- view, search, tour_start, tour_complete, article_click
  user_id UUID REFERENCES auth.users(id),
  article_id UUID REFERENCES help_articles(id),
  tour_id UUID REFERENCES help_tours(id),
  page_route TEXT,
  search_query TEXT,
  metadata JSONB DEFAULT '{}',
  created_at TIMESTAMPTZ DEFAULT now()
);
```

## RLS Policies

All tables have RLS enabled. Key policies:

- **help_articles**: Public read for published, admin write
- **help_tours**: Public read for published, admin write
- **help_categories**: Public read, admin write
- **user_onboarding_progress**: User can only read/write own progress
- **help_analytics**: Insert by authenticated users, admin read all
