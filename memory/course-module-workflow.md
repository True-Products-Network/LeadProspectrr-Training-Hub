# Course Module Creation Workflow

## Process for Creating New Training Modules

### 1. Receive Module Content
- User provides module content via file attachment (usually Markdown)
- Module typically includes lessons, learning objectives, exercises
- Content structure: Module title, promise, outcomes, then individual lessons

### 2. Analyze Module Structure
- Count the number of lessons
- Identify module week/number
- Extract lesson titles and learning goals
- Note any special requirements (randomized quiz answers, etc.)

### 3. Create JSON Structure
File location: `/root/.openclaw/workspace/leadprospectrr-training/skills/course-content-creator/module{X}-{name}.json`

Each lesson object includes:
- `lessonNumber`: Sequential number within module (check for conflicts with existing lessons)
- `slug`: URL-friendly lesson identifier (kebab-case)
- `title`: Lesson title
- `moduleWeek`: Module number
- `moduleName`: Full module name
- `learningGoal`: What students will learn
- `sections`: Array of content sections with icons and colors
  - Each section has: `title`, `icon`, `color`, `items` (array of content blocks)
  - Each item has: `icon`, `color`, `title`, `description`
- `keyPoint`: Main takeaway (string)
- `actionSteps`: Array of numbered action items with `number`, `title`, `description`
- `nextLessonTitle`: Title of following lesson (or "Module X Complete" for last lesson)
- `quizzes`: Array of 3 quiz questions with 4 options each
  - Each question has: `question`, `options` (array), `explanation`
  - Each option has: `option_text`, `is_correct` (boolean)

### 4. Quiz Best Practices
- Create exactly 3 quiz questions per lesson
- Each question has 4 options
- **RANDOMIZE** the correct answer position (not always option 2)
  - Position 1, 2, 3, or 4 should all be used across different questions
- Write clear explanations for correct answers
- Questions should test understanding, not just memorization

### 5. Available Icons
Common icons to use: target, pencil, users, link, image, video, star, book, checklist, warning, chat, document, settings, check, search, lightbulb, mail, bell, share, eye, clock, calendar, form, plus, arrow-right, check, info, refresh, shield, credit-card, building, toggle, dollar, hash, tag, edit, location, table, user, user-minus, users, minus, alert, x, copy, layers, save, mic, briefcase, tool, heart, play, minus, refresh, alert, book, layout

### 6. Generate SQL Files
```bash
cd /root/.openclaw/workspace/leadprospectrr-training/skills/course-content-creator
npx ts-node create-lesson.ts module{X}-{name}.json
```

This generates:
- Individual SQL files for each lesson in `generated-sql/`
- Combined `all-lessons.sql` file

### 7. Handle Lesson Number Conflicts
**CRITICAL**: Check if module already has lessons before assigning lesson numbers.

If existing lessons exist:
- Option A: Renumber new lessons to continue sequence (e.g., if lesson 1 exists, start at 2)
- Option B: Delete old lessons first if replacing

The unique constraint `(module_id, lesson_number)` will cause errors if numbers conflict.

### 8. Git Workflow
```bash
cd /root/.openclaw/workspace/leadprospectrr-training
git add skills/course-content-creator/module{X}-{name}.json
git add skills/course-content-creator/generated-sql/lesson_*.sql
git add skills/course-content-creator/generated-sql/all-lessons.sql
git commit -m "Add Module {X}: {Module Name} ({N} Lessons)

- Lesson 1: {Title}
- Lesson 2: {Title}
...

Each lesson includes learning goals, content sections, key points, action steps, and 3 quiz questions."
git push origin main
```

### 9. Confirmation
- Confirm number of lessons created
- List generated files
- Provide commit hash
- Note any special features (randomized answers, renumbered lessons, etc.)

## Modules Created So Far

| Module | Name | Lessons | Notes |
|--------|------|---------|-------|
| 5 | Opportunities and Pipelines | 10 | Redone with new content, lessons 2-11 (1 was existing) |
| 6 | Calendars and Appointment Booking | 9 | |
| 7 | Forms: Capturing Leads | 9 | |
| 8 | Funnels: Building a Simple Lead Capture Funnel | 7 | |
| 9 | CRM Overview | 10 | |
| 10 | Workflows: An Introduction | 7 | |
| 11 | Payments: Simple Invoices, Products, and Payment Links | 7 | |
| 12 | Tags: Organizing Contacts with Tags | 6 | |

## File Locations

- Source JSON: `leadprospectrr-training/skills/course-content-creator/module{X}-{name}.json`
- SQL files: `leadprospectrr-training/skills/course-content-creator/generated-sql/`
- Repo: `https://github.com/True-Products-Network/LeadProspectrr-Training-Hub.git`

## Special Requirements to Remember

1. **Randomize quiz answers**: Correct answer should appear in different positions (not always option 2)
2. **3 quizzes per lesson**: Exactly 3 questions with 4 options each
3. **Consistent structure**: All lessons follow the same JSON schema
4. **Icons and colors**: Use appropriate icons and color schemes for visual variety
5. **Action steps**: Include practical, actionable steps students can take
6. **Check for conflicts**: Always verify existing lesson numbers in a module before creating new ones

## JSON Validation
Before generating SQL, validate:
- All lessons have required fields
- Quiz options are properly formatted with `option_text` and `is_correct`
- No trailing commas in arrays/objects
- All quotes are properly escaped

## Troubleshooting

### Error: "duplicate key value violates unique constraint 'lessons_module_id_lesson_number_key'"
- Means a lesson with that number already exists in the module
- Solution: Renumber lessons or delete existing ones first

### Error: "Expected ',' or ']' after array element"
- JSON syntax error, usually missing comma between objects
- Check the line number in the error message

### SQL Generation Fails
- Check JSON is valid: `cat module{X}.json | python3 -m json.tool`
- Ensure all required fields are present
- Verify no undefined variables in content
