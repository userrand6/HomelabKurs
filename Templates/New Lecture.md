<%*
const title = tp.file.title;
const now = tp.date.now("YYYY-MM-DDTHH:mm:ss");
const date = tp.date.now("YYYY-MM-DD");

// Match title pattern: "Course Name - Lecture X"
const match = title.match(/^(.*) - Lecture (\d+)$/);

if (!match) {
  tR += "⚠️ Filename format should be: Course Name - Lecture X";
} else {
  let rawCourseName = match[1].trim();

  // Clean the course name for 'up:' by removing trailing digits
  const courseName = rawCourseName //.replace(/\s+\d+$/, "");

  const lectureNum = parseInt(match[2]);
  const prevLecture = lectureNum - 1;
  const nextLecture = lectureNum + 1;

  const prevTitle = prevLecture > 0 ? `${rawCourseName} - Lecture ${prevLecture}` : null;
  const nextTitle = `${rawCourseName} - Lecture ${nextLecture}`;

  tR += `---\n`;
  tR += `up: "[[${courseName}]]"\n`;
  if (prevTitle) tR += `prev: "[[${prevTitle}]]"\n`;
  tR += `next: "[[${nextTitle}]]"\n`;
  tR += `tags:\n  - Uni\n  - review\n`;
  tR += `created: ${now}\n`;
  tR += `due: ${date}\n`;
  tR += `Page: "[[${courseName}.pdf#page=]]"\n`;
  tR += `---\n\n`;

  tR += `## ${title}`;
}
%>
