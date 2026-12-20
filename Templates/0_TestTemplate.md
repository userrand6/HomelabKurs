<%*
/**
 * Insert an internal link to the note that was active
 * when this note was created.
 *
 * 1. `app.workspace.lastActiveFile` == the TFile that
 *    had focus right before the new-note command ran.:contentReference[oaicite:0]{index=0}
 * 2. `app.fileManager.generateMarkdownLink()` builds a
 *    wikilink that respects your “Files & Links” settings.
 */
const origin = app.workspace.lastActiveFile;          // might be null if no note was open
const now = tp.date.now("YYYY-MM-DDTHH:mm:ss");


  tR += `---\n`;

if (origin) {
  const link = app.fileManager.generateMarkdownLink(
      origin,                 // file to link to
      tp.file.folder(true)    // folder of *this* new note (for relative paths)
  );
  tR += `up: "${link}"\n`;

} else {
  tR += `up: [[ToAssign]]\n`;
}

  tR += `tags:\n  - fleeting\n`;
  tR += `created: ${now}\n`;
  tR += `---\n\n`;
  tR += `## `;

_%>