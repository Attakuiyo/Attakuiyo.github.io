# Pu Ern Kow: homepage

A simple academic homepage: **https://attakuiyo.github.io**

There is no template and no build step. Every section of the page is a folder, and every `.md` file in that folder becomes one item on the page. **To add something, upload one new `.md` file.**

```
index.html        the page itself (header, layout, styling)
photo.jpg         profile photo (you add this)
about-me/         "About Me" and "Research Interests" text
publications/     one file per paper
conferences/      one file per talk or poster
experience/       education and research positions
teaching/         teaching experience and courses
awards/           awards and scholarships
preview.bat       preview on your computer before uploading
.nojekyll         tells GitHub to serve the files as they are (keep it)
```

---

## Adding a new item (the usual job)

1. Copy an existing file in the right folder and rename it, for example `publications/2027-new-paper.md`.
   The file name is up to you: no spaces, ending in `.md`.
2. Edit the lines between the two `---` lines. Keep the quotes.
3. Upload it to the same folder on GitHub: open the folder, click **Add file → Upload files**, then **Commit changes**.

The page updates within about 5 minutes. Press `Ctrl + F5` to refresh.
To **remove** an item, delete its file. To **change** one, edit its file.

**Order:** items are listed newest first, by their `date:` line. Use `YYYY-MM` or `YYYY-MM-DD`.

### Publication: `publications/xxx.md`
```markdown
---
title: "Title of the paper"
authors: "Pu Ern Kow*, Co-Author"
venue: "Journal Name"
year: "2027"
status: "Accepted"
link: "https://doi.org/..."
date: "2027-03"
---
Optional: a sentence or abstract here, shown in small text under the paper.
```
- His name in `authors` is made **bold** automatically.
- `status` is optional and appears as a small label, such as `Early Access` or `Accepted`. Delete the line once the paper is out.

### Conference or talk: `conferences/xxx.md`
```markdown
---
title: "Title of the talk"
type: "Invited talk"
event: "Name of the conference, University"
location: "City, Country"
date: "2027-05"
---
```
`type` can be anything: `Invited talk`, `Contributed talk`, `Poster`, …

### Academic experience: `experience/xxx.md`
```markdown
---
group: "Research Experience"
title: "Postdoctoral Researcher"
org: "Department, University, Country"
period: "2027 – present"
date: "2027-01"
---
Optional description. You can use **bold**, *italics*, [links](https://...) and lists:
- first point
- second point
```
`group` makes the sub-headings (for example `Education` or `Research Experience`). Groups appear in alphabetical order.

### Teaching: `teaching/xxx.md`
Same fields as experience, without `group`:
```markdown
---
title: "Lecturer, Stochastic Calculus"
org: "University"
period: "Fall 2027"
date: "2027-09"
---
```
A file **without** `date` and `period` becomes a plain block with a heading. That's how the "courses I can teach" lists work. Such blocks appear after the dated items, in file-name order.

### Award: `awards/xxx.md`
```markdown
---
title: "Name of the award"
org: "Awarding body"
period: "2027"
date: "2027"
---
```

### About me: `about-me/*.md`
Each file is one section, shown in file-name order (`1-about.md`, then `2-research-interests.md`). Write normal text below the `---` lines.
In `2-research-interests.md`, the line `style: "cards"` shows the list as boxes. Write each line as `- **Topic** short description`.

---

## Profile photo

Upload a **square** photo named exactly **`photo.jpg`** next to `index.html`. Until then the page shows "PK" in a circle.
If the photo is a PNG, open `index.html`, find `src="photo.jpg"` and change it to `src="photo.png"`.

Name, position, email, ORCID and GitHub links are at the top of `index.html`, under "Header".

---

## Publish (first time)

1. Signed in as **Attakuiyo**, create a **public** repository named exactly **`Attakuiyo.github.io`**.
   Don't tick "Add a README".
2. Click **uploading an existing file** and drag in **everything** in this folder (all 6 folders, `index.html`, `.nojekyll`, `photo.jpg`, …). Then click **Commit changes**.
3. Go to **Settings → Pages → Source** and choose **Deploy from a branch**, then branch **main**, then folder **/ (root)**, then **Save**.
4. After 1–2 minutes, open https://attakuiyo.github.io.

`.nojekyll` is optional. If the upload skips it, the site still works.

---

## Preview on your computer

Double-click **`preview.bat`**. It opens http://localhost:8000 showing the files in this folder, so you can check a new `.md` before uploading. Close the black window to stop it. It needs Python, which is already on this PC.

Opening `index.html` directly (double-click) does **not** work: the page needs to read the folders.
