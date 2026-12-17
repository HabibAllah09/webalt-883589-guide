# دليل تطوير الويب — دورات المركز الجماهيري (883589)

Full static source code for the 19-lesson Arabic web development guide and course-management project (`MatnasApi`).

## Project Structure

- `index.html` — Main landing page, course overview, lesson map, and downloads section
- `book.html` — Project book (كتاب المشروع) guide and chapter checklist
- `lesson-1.html` … `lesson-19.html` — All 19 interactive lessons (code blocks, copy buttons, challenges, solutions)
- `assets/`
  - `style.css` — Complete stylesheet (RTL layout, light/dark themes, responsive design)
  - `site.js` — Theme toggle, copy-to-clipboard, interactive challenge tabs, table of contents, mobile menu, and search modal
  - `search-index.js` — Client-side search index (`window.SEARCH_INDEX`)
  - `favicon.svg` — Site icon
  - `img/*.webp` — Lesson screenshots and UI previews
- `downloads/`
  - `project-book-template.docx` — Word template for the student project book
  - `MatnasApi-L10.zip` — Complete ASP.NET Core (.NET 8) project at Lesson 10
  - `MatnasApi-L19.zip` — Complete ASP.NET Core (.NET 8) project at Lesson 19 (all extensions)
  - `01-tables.sql`, `02-seed.sql`, `03-course-image.sql`, `04-branch-location.sql` — SQL Server scripts in order

## Running Locally on PC

Because the guide is 100% static HTML, CSS, and JavaScript, it requires no build step:

1. **Quickest:** Unzip the folder and open `index.html` in any browser.
2. **Recommended (local web server — ensures all downloads and links behave identically to production):**
   - With VS Code: install the **Live Server** extension, right-click `index.html`, and choose **Open with Live Server**.
   - With Python:
     ```bash
     python -m http.server 8000
     ```
     Then open `http://localhost:8000`.
   - With Node.js:
     ```bash
     npx serve .
     ```

## Hosting for Students (Free, No Account Required for Students)

You can host this folder directly on any static host and email the link to your students:

- **GitHub Pages:** Push the folder to a GitHub repository and enable Pages in Settings.
- **Netlify Drop:** Drag and drop the unzipped folder onto https://app.netlify.com/drop.
- **Cloudflare Pages / Vercel:** Upload the folder or connect a GitHub repository.
