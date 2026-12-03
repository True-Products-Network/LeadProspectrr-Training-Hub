# Keep this file empty (or with only comments) to skip heartbeat API calls.

# Add tasks below when you want the agent to check something periodically.

# Dec 5, 2026 - Speaker Interact V3.1 All Phases Complete
# - All 5 phases delivered Dec 5, 2026
# - V3.1 is feature-complete, awaiting UI polish and bug fixes
# - Status: Awaiting Nigel's review and any final adjustments

# Dec 3, 2026 - Major Session Complete
# - GHL Polling System: Hourly cron + manual sync
# - Automatic Event Status: Daily at 6am CT
# - Survey fixes: standalone QR, contact validation, question types
# - Resource system: external URLs only
# - Clone survey: version conflicts fixed
# - Response badges: priority_booking_lead green, Hot Leads red
# - Onboarding checklist reordered with Resources step
# - Mobile UX improvements
# - All pushed to main branch
# - Status: Ready for testing

# Dec 5, 2026 - Notifications Webhook Update
# - Added fullSpeakerName and phoneNumber to notification settings webhook payload
# - File: app/api/settings/notifications/route.ts
# - Pulls display_name from speakers table (falls back to users first_name/last_name/email)
# - Pulls phone from speakers.phone (falls back to users.phone)
# - GHL webhook URL: https://services.leadconnectorhq.com/hooks/Y75D8z0j5aPHXtDyWr3y/webhook-trigger/...

# Dec 4, 2026 - Lead Scoring V2 Proposal (SUPERSEDED)
# - PROPOSAL_LEAD_SCORING_V2.md created and pushed to main
# - SUPERSEDED by Commercial Intelligence V3.1 (Dec 2026)
# - Gap analysis confirms V3.1 covers all core requirements
# - No implementation required from V2 proposal
