-- Re-seed all 14 articles (idempotent - safe to run again)
-- This will insert missing articles and update existing ones

INSERT INTO help_articles (title, slug, content, category_id, status, sort_order, search_keywords) VALUES
(
  'Dashboard Overview',
  'dashboard-overview',
  'The Dashboard is your command center for Speaker Interact. It gives you a real-time view of your speaking business.

What You Will See:
- Total responses from your audience
- Commercial opportunities detected by AI
- Testimonials collected
- Recent activity

The Four Pillars:
1. Interact - Audience feedback and engagement
2. Decide - Commercial opportunities and decisions
3. Collect - Testimonials and social proof
4. Analyze - Reports and insights

Quick Start:
1. Create your first event
2. Set up a survey for that event
3. Share the survey QR code with your audience
4. Watch responses come in real-time',
  (SELECT id FROM help_categories WHERE slug = 'dashboard'),
  'published',
  1,
  ARRAY['dashboard', 'overview', 'home', 'getting started']
),
(
  'Understanding Your Stats',
  'understanding-stats',
  'Your dashboard shows key metrics that help you understand your speaking business performance.

Response Count: Total feedback submissions from all your events.

Opportunity Score: AI-detected commercial interest from your audience.

Testimonials: Positive feedback you can use for marketing.

Engagement Rate: How actively your audience participates.

Best Practice: Check your dashboard weekly to spot trends and follow up on opportunities quickly.',
  (SELECT id FROM help_categories WHERE slug = 'dashboard'),
  'published',
  2,
  ARRAY['stats', 'metrics', 'numbers', 'analytics']
),
(
  'Creating Your First Event',
  'creating-first-event',
  'Events are the foundation of Speaker Interact. Each speaking engagement you create becomes a hub for collecting feedback and discovering opportunities.

How to Create an Event:
1. Click "New Event" from the Events page
2. Enter event name, date, and location
3. Add host organization details
4. Set your speaking topics
5. Save and activate

Why This Matters:
Every event is a chance to gather testimonials, identify commercial opportunities, and build your speaking pipeline.

Tips:
- Create events before you speak so surveys are ready
- Add host details for better follow-up
- Set topics to help AI understand your expertise',
  (SELECT id FROM help_categories WHERE slug = 'events'),
  'published',
  1,
  ARRAY['events', 'create', 'first event', 'speaking']
),
(
  'Managing Events',
  'managing-events',
  'Once you have created events, you can manage them from the Events page.

Event Status:
- Draft: Event is being prepared
- Active: Event is live and accepting responses
- Completed: Event has passed

Actions You Can Take:
- Edit event details
- Link surveys to events
- View responses by event
- Clone events for recurring engagements

Best Practice: Keep events organized by date and follow up within 48 hours of completion.',
  (SELECT id FROM help_categories WHERE slug = 'events'),
  'published',
  2,
  ARRAY['events', 'manage', 'edit', 'status']
),
(
  'Understanding Responses',
  'understanding-responses',
  'Responses are the feedback and data collected from your audience through surveys.

Response Types:
- Ratings: Numerical scores for specific questions
- Text: Open-ended feedback and testimonials
- Commercial: Interest in your products or services
- NPS: Loyalty and recommendation scores

AI Analysis:
Speaker Interact uses AI to analyze responses and identify:
- Commercial opportunities (hot leads)
- Testimonial-worthy comments
- Sentiment and engagement levels
- Follow-up recommendations

Viewing Responses:
- Filter by event, survey, or date
- Sort by score, sentiment, or date
- Export for further analysis
- Route opportunities to your CRM',
  (SELECT id FROM help_categories WHERE slug = 'responses'),
  'published',
  1,
  ARRAY['responses', 'feedback', 'analysis', 'ai']
)
ON CONFLICT (slug) DO UPDATE SET
  title = EXCLUDED.title,
  content = EXCLUDED.content,
  category_id = EXCLUDED.category_id,
  status = EXCLUDED.status,
  sort_order = EXCLUDED.sort_order,
  search_keywords = EXCLUDED.search_keywords,
  updated_at = NOW();

-- Verify count
SELECT COUNT(*) as article_count FROM help_articles;
