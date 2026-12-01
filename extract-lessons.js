const fs = require('fs');
const path = require('path');

// Read both SQL files for Module 21
const load1 = fs.readFileSync(
  '/root/.openclaw/workspace/leadprospectrr-training/skills/course-content-creator/generated-sql/leadprospectrr-training/supabase/migrations/module21-load1-lessons1-3.sql',
  'utf8'
);
const load2 = fs.readFileSync(
  '/root/.openclaw/workspace/leadprospectrr-training/skills/course-content-creator/generated-sql/leadprospectrr-training/supabase/migrations/module21-load2-lessons4-7.sql',
  'utf8'
);

const outputDir = '/root/.openclaw/workspace/module21-html-export';
if (!fs.existsSync(outputDir)) {
  fs.mkdirSync(outputDir, { recursive: true });
}

// Extract lessons from SQL - the content spans multiple lines
function extractLessons(sql) {
  const lessons = [];
  
  // Find all INSERT blocks for lessons
  const insertRegex = /INSERT INTO public\.lessons \(\s*module_id,\s*lesson_number,\s*title,\s*slug,\s*content,\s*is_published,\s*sort_order,[\s\S]*?\) VALUES \(\s*v_module_id,\s*(\d+),\s*'([^']+)',\s*'([^']+)',\s*'([\s\S]*?)',\s*true,/g;
  
  let match;
  while ((match = insertRegex.exec(sql)) !== null) {
    const lessonNumber = match[1];
    const title = match[2].replace(/''/g, "'");
    const slug = match[3];
    let html = match[4].replace(/''/g, "'");
    
    lessons.push({
      lessonNumber,
      title,
      slug,
      html
    });
  }
  
  return lessons;
}

// Extract quizzes
function extractQuizzes(sql) {
  const quizzes = [];
  
  // Match quiz INSERT statements
  const quizRegex = /INSERT INTO public\.lesson_quizzes \(lesson_id, question, options, correct_answer, explanation, sort_order\)\s*VALUES \(\s*v_lesson_id,\s*'([^']+)',\s*'([^']+)'::jsonb,\s*'([^']+)',\s*'([^']+)',\s*(\d+)\s*\)/g;
  
  let match;
  while ((match = quizRegex.exec(sql)) !== null) {
    quizzes.push({
      question: match[1].replace(/''/g, "'"),
      options: match[2].replace(/''/g, "'"),
      correctAnswer: match[3].replace(/''/g, "'"),
      explanation: match[4].replace(/''/g, "'"),
      sortOrder: match[5]
    });
  }
  
  return quizzes;
}

// Process both files
const allLessons = [];
const allQuizzes = [];

[load1, load2].forEach((sql, idx) => {
  console.log(`Processing load ${idx + 1}...`);
  const lessons = extractLessons(sql);
  const quizzes = extractQuizzes(sql);
  
  allLessons.push(...lessons);
  allQuizzes.push(...quizzes);
  
  console.log(`  Found ${lessons.length} lessons, ${quizzes.length} quiz questions`);
});

// Write each lesson as a clean HTML file
allLessons.forEach((lesson, idx) => {
  const filename = `lesson-${String(idx + 1).padStart(2, '0')}-${lesson.slug}.html`;
  const filepath = path.join(outputDir, filename);
  
  // Wrap in a basic HTML structure with Tailwind CDN
  const fullHtml = `<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <title>${lesson.title}</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="bg-gray-50 min-h-screen p-8">
  <div class="max-w-4xl mx-auto">
    <h1 class="text-3xl font-bold text-slate-900 mb-8">${lesson.title}</h1>
    ${lesson.html}
  </div>
</body>
</html>`;
  
  fs.writeFileSync(filepath, fullHtml);
  console.log(`Written: ${filename}`);
});

// Write a summary file with quiz data
const quizSummary = allQuizzes.map((q, idx) => {
  try {
    return {
      question: q.question,
      options: JSON.parse(q.options),
      correctAnswer: q.correctAnswer,
      explanation: q.explanation
    };
  } catch (e) {
    return {
      question: q.question,
      options: q.options,
      correctAnswer: q.correctAnswer,
      explanation: q.explanation,
      parseError: true
    };
  }
});

fs.writeFileSync(
  path.join(outputDir, 'quizzes.json'),
  JSON.stringify(quizSummary, null, 2)
);

// Write a plain text quiz file for easy copy/paste
let quizText = 'MODULE 21 QUIZZES\n================\n\n';
quizSummary.forEach((q, idx) => {
  quizText += `Question ${idx + 1}: ${q.question}\n`;
  if (Array.isArray(q.options)) {
    q.options.forEach((opt, optIdx) => {
      const marker = opt === q.correctAnswer ? ' ✓ CORRECT' : '';
      quizText += `  ${String.fromCharCode(65 + optIdx)}. ${opt}${marker}\n`;
    });
  }
  quizText += `\nExplanation: ${q.explanation}\n\n---\n\n`;
});

fs.writeFileSync(path.join(outputDir, 'quizzes.txt'), quizText);

console.log(`\nTotal: ${allLessons.length} lessons exported to ${outputDir}`);
console.log(`Total: ${allQuizzes.length} quiz questions exported to quizzes.json and quizzes.txt`);
