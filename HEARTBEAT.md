```markdown
# Keep this file empty (or with only comments) to skip heartbeat API calls.

# Add tasks below when you want the agent to check something periodically.

# Dec 4, 2026 - Talkadot Lead Scoring Proposal
# - PROPOSAL_LEAD_SCORING_V2.md created and pushed to main
# - Awaiting Nigel's approval before implementation
# - 5-phase implementation plan ready (8 weeks total)

# Dec 5, 2026 - Speaker Interact V3.1 Phase 0-4 COMPLETE (see below)
# - All 5 phases delivered Dec 5, 2026
# - V3.1 is feature-complete, awaiting UI polish and bug fixes

# Dec 5, 2026 - Notifications Webhook Update
# - Added fullSpeakerName and phoneNumber to notification settings webhook payload
# - File: app/api/settings/notifications/route.ts
# - Pulls display_name from speakers table (falls back to users first_name/last_name/email)
# - Pulls phone from speakers.phone (falls back to users.phone)
# - GHL webhook URL: https://services.leadconnectorhq.com/hooks/Y75D8z0j5aPHXtDyWr3y/webhook-trigger/...

# Dec 5, 2026 - Speaker Interact V3.1 Phase 0 COMPLETE
# - Nigel approved V3.1 direction, all 8 offer types, auto-routing
# - Phase 0 DELIVERED:
#   ✅ Production schema migration (20241205_v31_phase0_schema.sql)
#   ✅ 5 new tables: speaker_offer_config, commercial_opportunities, opportunity_activities, integration_sync_log, contact_identities
#   ✅ 11 new enums, RLS policies, seed function for default offers
#   ✅ Dashboard shell with four pillars UI at /dashboard
#   ✅ Views for event opportunity summary and speaker pipeline
# - NO HARDCODING - production from first commit
# - GHL API confirmed available (Agency/Unlimited plan)
# - Next: Phase 1 - AI Intelligence Pilot (analyze existing responses, scoring, review queue)

# Dec 5, 2026 - Speaker Interact V3.1 Phase 1 COMPLETE
# - AI Intelligence Pilot: building AI processing pipeline
# - Evidence extraction, bounded scoring, review queue
# - OpenAI API integration for sentiment and intent detection
# - Phase 1 DELIVERED:
#   ✅ lib/ai-scoring.ts: OpenAI-powered analysis with evidence extraction
#   ✅ 6-dimension bounded scoring (0-100): explicit, contextual, fit, behavior, engagement, contact
#   ✅ POST /api/ai/process-response: Single response analysis pipeline
#   ✅ POST /api/ai/batch-process: Batch processing for historical data
#   ✅ /decisions: Commercial Decisions Center with filterable queue
#   ✅ /opportunities/[id]: Detailed view with score breakdown + evidence
#   ✅ Conservative scoring: praise != commercial intent
#   ✅ Auto-route based on speaker configuration
# - Next: Phase 2 - Commercial Questionnaire (conditional questions, offer config)

# Dec 5, 2026 - Speaker Interact V3.1 Phase 2 COMPLETE
# - Commercial Questionnaire: configurable conditional questions
# - Speaker offer configuration UI
# - Survey extension with commercial step
# - Phase 2 DELIVERED:
#   ✅ Speaker offer config page at /speakers/[id]/offers
#   ✅ Toggle enable/disable for all 8 offer types
#   ✅ Auto-route configuration per offer (score threshold, confidence, permission)
#   ✅ Extended survey with commercial step
#   ✅ Multi-select offer types with conditional follow-up questions
#   ✅ Timeline selection (ASAP, 3 months, 6 months, exploring)
#   ✅ Commercial responses stored for AI processing
# - Next: Phase 3 - Commercial Decisions + Outbound Routing (GHL tags, flags, sync)

# Dec 5, 2026 - Speaker Interact V3.1 Phase 3 COMPLETE
# - Commercial Decisions + Outbound Routing
# - GHL tags, flags, opportunity sync
# - Phase 3 DELIVERED:
#   ✅ lib/ghl-router.ts: Complete GHL integration module
#   ✅ Contact upsert with deduplication by email
#   ✅ Opportunity creation with custom fields (si_score, si_opportunity_type, si_event_id)
#   ✅ Evidence notes with relevance scores
#   ✅ Configurable pipeline/stage/workflow per offer type
#   ✅ POST /api/opportunities/[id]/route: Route to GHL
#   ✅ RouteToGHLButton component with loading state
#   ✅ Integration sync logging for audit trail
# - Next: Phase 4 - Dashboard + Decision Center (event views, action queue, drill-down)

# Dec 5, 2026 - Speaker Interact V3.1 Phase 4 COMPLETE
# - Dashboard + Decision Center
# - Event views, action queue, drill-down metrics
# - Phase 4 DELIVERED:
#   ✅ Enhanced dashboard with four pillars
#   ✅ Real opportunity stats (total, high priority, pending, routed, won)
#   ✅ Actionable queue banner when review needed
#   ✅ Quick stats sidebar
#   ✅ Quick actions for common tasks
#   ✅ V3.1 status card
#   ✅ Clickable pillar cards
#   ✅ Consistent header styling
# - Next: UI consistency review and polish
```

## Related

- [Heartbeat config](/gateway/config-agents)
