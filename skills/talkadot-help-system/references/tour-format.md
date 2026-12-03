# Guided Tour Step Format

## JSONB Structure

Each tour's `steps` column is a JSONB array of step objects:

```json
[
  {
    "target": "[data-tour=\"dashboard-pillars\"]",
    "title": "Welcome to Your Dashboard",
    "content": "This is your command center...",
    "position": "bottom",
    "action": "Click 'Events' in the sidebar"
  }
]
```

## Step Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `target` | string | Yes | CSS selector for the element to highlight |
| `title` | string | Yes | Step title shown in tooltip |
| `content` | string | Yes | Step description/explanation |
| `position` | string | No | Tooltip position: `top`, `bottom`, `left`, `right` (default: `bottom`) |
| `action` | string | No | Optional call-to-action text (e.g., "Click 'Save' button") |

## Target Selector Patterns

Use `data-tour` attributes on page elements:

```tsx
// In page/component
<div data-tour="dashboard-pillars">...</div>
<button data-tour="new-event-btn">...</button>
```

Then reference in tour step:
```json
{ "target": "[data-tour=\"dashboard-pillars\"]" }
```

## Common Targets

| Target | Page | Element |
|--------|------|---------|
| `dashboard-pillars` | /dashboard | Four pillar cards |
| `events-link` | Any | Sidebar Events nav |
| `surveys-link` | Any | Sidebar Surveys nav |
| `decisions-link` | Any | Sidebar Decisions nav |
| `settings-link` | Any | Sidebar Settings nav |
| `new-event-btn` | /events | Create event button |
| `new-survey-btn` | /surveys | Create survey button |
| `opportunity-score` | /decisions | Score display |
| `route-ghl-btn` | /decisions | Route to GHL button |
| `speaker-offers` | /speakers | Offers section |
| `ghl-settings` | /settings/integrations/ghl | GHL config |

## Tour Priority

- `priority` column controls auto-suggestion order
- Higher numbers = suggested first
- Getting Started tour: priority 100
- Creating an Event: priority 90
- Setting Up Surveys: priority 80
- etc.

## Target Pages

`target_pages` array controls which pages show the tour:

```json
["/dashboard"]           -- Only on dashboard
["/events", "/events/*"] -- Events page and sub-pages
```
