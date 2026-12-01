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

// Extract lessons from SQL
function extractLessons(sql) {
  const lessons = [];
  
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

// Process both files
const allLessons = [];

[load1, load2].forEach((sql, idx) => {
  console.log(`Processing load ${idx + 1}...`);
  const lessons = extractLessons(sql);
  allLessons.push(...lessons);
  console.log(`  Found ${lessons.length} lessons`);
});

// Write each lesson as inner content only (no HTML wrapper)
allLessons.forEach((lesson, idx) => {
  const filename = `lesson-${String(idx + 1).padStart(2, '0')}-${lesson.slug}-inner.html`;
  const filepath = path.join(outputDir, filename);
  
  // Just the inner content div - no HTML/HEAD/BODY wrapper
  const innerHtml = lesson.html;
  
  fs.writeFileSync(filepath, innerHtml);
  console.log(`Written: ${filename}`);
});

// Also create a combined file with all lessons for easy reference
let combinedHtml = '';
allLessons.forEach((lesson, idx) => {
  combinedHtml += `\n<!-- LESSON ${idx + 1}: ${lesson.title} -->\n`;
  combinedHtml += `<div class="lesson-separator border-t-4 border-blue-500 my-12 pt-8">\n`;
  combinedHtml += `  <h2 class="text-2xl font-bold text-slate-900 mb-6">Lesson ${idx + 1}: ${lesson.title}</h2>\n`;
  combinedHtml += lesson.html;
  combinedHtml += `\n</div>\n`;
});

fs.writeFileSync(path.join(outputDir, 'all-lessons-inner.html'), combinedHtml);
console.log(`Written: all-lessons-inner.html`);

console.log(`\nTotal: ${allLessons.length} inner content files exported`);
