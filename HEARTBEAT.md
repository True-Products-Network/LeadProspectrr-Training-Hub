```markdown
# Keep this file empty (or with only comments) to skip heartbeat API calls.

# Add tasks below when you want the agent to check something periodically.

# Dec 4, 2026 - Talkadot Lead Scoring Proposal
# - PROPOSAL_LEAD_SCORING_V2.md created and pushed to main
# - Awaiting Nigel's approval before implementation
# - 5-phase implementation plan ready (8 weeks total)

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
```

## Related

- [Heartbeat config](/gateway/config-agents)
