---
epoch: 1795869622736
mode: agent
backendId: codex
sessionId: "01a2222b-60e7-7a32-ae5f-fe2546da754e"
topic: "--- type: instruction for: Obsidian AI (Claudian / Copilot a…"
model: '{"baseModelId":"gpt-6-luna","effort":"low"}'
tags:
  - copilot-conversation
usage: '{"usedTokens":30305,"contextWindow":828400,"updatedAt":1795880077505}'
lastAccessedAt: 1795879710807
---

**user**: ---
type: instruction
for: Obsidian AI (Claudian / Copilot agent)
---
# Organise this folder (instructions for the Obsidian AI)

I pasted the `T-Tech` folder into the vault. Please file it as below. Move files, do not copy. Do not delete anything that already exists. Do not run npm or open `app/` code.

## 1. The project -> its own catalogue folder
- Create `02 Projects/Software/UI projects catalogue/` if it does not exist.
- Move this whole `T-Tech` folder into it and rename it `T-Tech sample 1` (first UI sample I made; a React + Tailwind v4 build of a calm editorial site). Final path: `02 Projects/Software/UI projects catalogue/T-Tech sample 1/`.
- Create `02 Projects/Software/UI projects catalogue/UI projects catalogue.md` with frontmatter `type: ui-project-index` and a table: Name, Date (2026-11-28), Stack (React, Tailwind v4, shadcn tokens), Feel (calm, editorial, flat), Link, Status. First row: [[T-Tech sample 1/README|T-Tech sample 1]], status `sample`. Add a Dataview block listing notes with `type = "ui-project"`.
- Add frontmatter to `T-Tech sample 1/README.md` if missing: `type: ui-project`, `tags: [ui-project, sample]`.
- This is a UI sample, not the real print-shop site. Do not link it into `TTECH_WEBSITE`.

## 2. The inspo screenshots -> UI library attachments
- Move both PNGs from `inspo-images/` to `02 Projects/Software/_Shared/UI library/_Attachments/ui-inspo/`. Keep the file names exactly (the notes embed them by name).
- The other screenshots in `Design/screenshots/` stay with the project.

## 3. The inspo notes -> Inspiration folder
- Move the two notes in `inspo-notes/` (`Calm editorial home - desktop.md`, `Calm editorial checkout - mobile.md`) to `02 Projects/Software/_Shared/UI library/Inspiration/`.
- Open `_index section to add.md` and insert its block into `Inspiration index.md` above `## All notes (Dataview)`. Then delete `_index section to add.md`.
- Check each note shows its image inline. If an image does not show, fix the filename in the `![[...]]` embed, not the image.
- Keep the tags as they are (`ui-inspo`, `layout-inspo`, `priority/high`; the home note also has `ttech-candidate`).

## 4. Clean up
- Delete the now-empty `inspo-images/` and `inspo-notes/` folders and this file.
- Tell me what you moved and anything that did not match.
<!-- copilot-message {"notes":["02 Projects/Software/Shared/UI library/Components/BranchedMenu.md"]} -->
[Timestamp: 2026/11/28 14:40:22]

**ai**: I’ll inspect the pasted folder and the existing catalogue and Inspiration index first, then move the requested items and update the notes. I’ll leave the project’s `app/` code unopened and won’t run npm.The pasted content doesn’t match the described package: there is no `inspo-images/`, `inspo-notes/`, index snippet, or README. The `T-Tech` folder contains a nested `T-Tech/` with only `API contract.md` plus `app/` files (which I have not opened). I’m checking the rest of the outer folder to determine exactly what can be moved without overwriting existing material.
<!-- copilot-message {"tools":["Get-ChildItem -Force | Select-Object Name,Mode; rg --files -g '!**/app/**' | rg '(^|/)(T-Tech|inspo-images|inspo-notes|UI projects catalogue|Inspiration)(/|$)|UI projects catalogue\\.md|Inspiration index\\.md' (execute)","Get-ChildItem -Force -LiteralPath 'T-Tech' | Select-Object Name,Mode; Get-ChildItem -Force -LiteralPath 'T-Tech' -Recurse -File | Where-Object { $_.FullName -notmatch '\\\\app\\\\' } | Select-Object -ExpandProperty FullName; Get-ChildItem -Force -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\Inspiration' | Select-Object Name; Get-Content -Raw -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\Inspiration\\Inspiration index.md' (execute)","Get-ChildItem -Force -LiteralPath 'T-Tech' -Recurse -Directory | Select-Object -ExpandProperty FullName; Get-ChildItem -Force -LiteralPath 'T-Tech' -Recurse -File | Where-Object { $_.Name -notmatch '\\.(js|jsx|ts|tsx|css|html|json)$' } | Select-Object -ExpandProperty FullName; rg --files -g '!**/app/**' | rg '(inspo-images|inspo-notes|_index section to add|Calm editorial|T-Tech|README\\.md)' (execute)","Get-ChildItem -LiteralPath 'T-Tech\\T-Tech' -Force -Recurse -File | Select-Object -ExpandProperty FullName; rg --files | rg 'inspo|index section|Calm editorial' (execute)","Get-ChildItem -LiteralPath 'T-Tech' -Force -Recurse -File | Select-Object FullName,Length; Get-ChildItem -LiteralPath '02 Projects\\Software' -Force | Select-Object Name,Mode; Get-ChildItem -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\_Attachments\\ui-inspo' -Force | Select-Object -First 2 Name (execute)","Get-ChildItem -LiteralPath '02 Projects\\Software' -Directory | ForEach-Object Name; Test-Path -LiteralPath '02 Projects\\Software\\UI projects catalogue'; Get-ChildItem -LiteralPath 'T-Tech' -Force | Select-Object Name,Mode (execute)"]} -->
[Timestamp: 2026/11/28 14:40:22]

**user**: ---
type: instruction
for: Obsidian AI (Claudian / Copilot agent)
---
# Organise the T-Tech folder (instructions for the Obsidian AI)

I pasted the `T-Tech` folder into the vault. It contains `app/` (a React project), `Design/screenshots/` (18 PNG screenshots), a few notes (`README.md`, `Screen spec.md`, `API contract.md`, `Token sheet.md`) and `T-Tech UI screenshots - AI prompts.md`. File it as below. Move files, never copy. Delete nothing that already existed. Do not run npm or open files inside `app/`.

## 1. Screenshots -> UI library inspo attachments
- Move **every** `.png` in `T-Tech/Design/screenshots/` into `02 Projects/Software/_Shared/UI library/_Attachments/ui-inspo/`. Keep the file names exactly, because the prompts note embeds them by name. If a name already exists there, tell me instead of overwriting.
- Leave `Design/screenshots/` in place and empty, or remove it if empty.

## 2. Prompts note -> Inspiration folder
- Move `T-Tech UI screenshots - AI prompts.md` into `02 Projects/Software/_Shared/UI library/Inspiration/`.
- Open it and check that every `![[...png|...]]` image shows inline. Fix any broken embed by correcting the name in the note, not by renaming the image.
- Open `02 Projects/Software/_Shared/UI library/Inspiration/Inspiration index.md`. Directly above `## All notes (Dataview)` add this block, and change nothing else:

  ## T-Tech UI sample 1 screens (high priority) #priority/high
  [[T-Tech UI screenshots - AI prompts]]
  ![[home-desktop-montserrat-charter.png|260]]
  18 picture(s) · feel: calm, editorial, flat · tags: #ui-inspo #layout-inspo · only the home desktop is a maybe for the T-Tech print shop

## 3. The project -> its own catalogue folder
- Create `02 Projects/Software/UI projects catalogue/` if it does not exist.
- Move the `T-Tech` folder (now holding `app/` and the notes) into it and rename it `T-Tech sample 1`. Final path: `02 Projects/Software/UI projects catalogue/T-Tech sample 1/`.
- Create `02 Projects/Software/UI projects catalogue/UI projects catalogue.md` with frontmatter `type: ui-project-index` and a table (Name, Date, Stack, Feel, Status). First row: [[T-Tech sample 1/README|T-Tech sample 1]], 2026-11-28, React + Tailwind v4 + shadcn tokens, calm editorial flat, sample. Add a Dataview block listing notes where `type = "ui-project"`.
- Add frontmatter to `T-Tech sample 1/README.md` if missing: `type: ui-project`, `tags: [ui-project, sample]`.
- This is a UI sample, not the real print-shop site. Do not link it into `TTECH_WEBSITE`.

## 4. Report
Tell me what you moved and anything that did not match.
<!-- copilot-message {"notes":["02 Projects/Software/Shared/UI library/Components/BranchedMenu.md"]} -->
[Timestamp: 2026/11/28 14:54:34]

**ai**: I’ll follow the clarified folder contents, move the 18 screenshots and prompts note, update the Inspiration index, and file the project. I’ll keep `app/` unopened and won’t run npm. First I’m checking filenames, collisions, and the supplied prompt note’s embeds.The actual vault still lacks `Design/screenshots/` and the named README/spec/token notes; the folder currently has just the prompts note and a nested `T-Tech` with `API contract.md` plus `app/`. The 18 PNGs appear absent from the supplied folder, so I can’t perform their moves or confirm inline image display. I’ll proceed with the items present and report that mismatch clearly.The prompts note is now in Inspiration and the requested index block is inserted. I’ve moved the existing nested project directory under the catalogue as `T-Tech sample 1`. I’m checking whether a README can be added based on the actual files, and confirming the moves and remaining screenshot availability.Moved the existing nested project directory to [T-Tech sample 1](/C:/Users/PRINCE/Documents/GitHub/Obsidian%20Vault/Wayne/02%20Projects/Software/UI%20projects%20catalogue/T-Tech%20sample%201) and moved the prompts note to [Inspiration](/C:/Users/PRINCE/Documents/GitHub/Obsidian%20Vault/Wayne/02%20Projects/Software/_Shared/UI%20library/Inspiration/T-Tech%20UI%20screenshots%20-%20AI%20prompts.md). Added the requested index block, catalogue note, and README with frontmatter.

The folder contents did not match the description: no `Design/screenshots/` or 18 PNGs were present, and the project contained only `app/` and `API contract.md` besides the prompts note. The prompt note’s PNG embeds therefore cannot be verified or displayed yet. I left `app/` untouched, ran no npm commands, and did not link the sample into `TTECH_WEBSITE`.Warning: This session was recorded with model `gpt-6-luna` but is resuming with `gpt-5.5`. Consider switching back to `gpt-6-luna` as it may affect Codex performance.


<!-- copilot-message {"tools":["Get-ChildItem -LiteralPath 'T-Tech' -Force -Recurse -File | Where-Object { $_.FullName -notmatch '\\\\app\\\\' } | Select-Object -ExpandProperty FullName; Get-ChildItem -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\_Attachments\\ui-inspo' -File | Select-Object -ExpandProperty Name; Get-Content -Raw -LiteralPath 'T-Tech\\T-Tech UI screenshots - AI prompts.md'; Get-Content -Raw -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\Inspiration\\Inspiration index.md' (execute)","Get-ChildItem -LiteralPath 'T-Tech' -Force; Get-ChildItem -LiteralPath 'T-Tech\\T-Tech' -Force; Get-ChildItem -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\_Attachments\\ui-inspo' -Filter '*.png' | Measure-Object | Select-Object -ExpandProperty Count; Get-ChildItem -LiteralPath '02 Projects\\Software\\UI projects catalogue' -Force -ErrorAction SilentlyContinue (execute)","Get-Content -LiteralPath 'T-Tech\\T-Tech UI screenshots - AI prompts.md' | Select-String -Pattern '!\\[\\[([^]|]+\\.png)\\|'; rg --files 'T-Tech' -g '*.png' -g '!**/app/**' (execute)","Editing files (edit): 02 Projects/Software/_Shared/UI library/Inspiration/Inspiration index.md","$dest = '02 Projects\\Software\\UI projects catalogue'; New-Item -ItemType Directory -Force -Path $dest | Out-Null; Move-Item -LiteralPath 'T-Tech\\T-Tech UI screenshots - AI prompts.md' -Destination '02 Projects\\Software\\_Shared\\UI library\\Inspiration\\T-Tech UI screenshots - AI prompts.md'; Move-Item -LiteralPath 'T-Tech\\T-Tech' -Destination (Join-Path $dest 'T-Tech sample 1') (execute)","Editing files (edit): 02 Projects/Software/UI projects catalogue/UI projects catalogue.md","Get-ChildItem -LiteralPath '02 Projects\\Software\\UI projects catalogue\\T-Tech sample 1' -Force | Select-Object Name,Mode; Get-ChildItem -LiteralPath '02 Projects\\Software\\UI projects catalogue\\T-Tech sample 1' -Recurse -File -Filter 'README.md' | Select-Object -ExpandProperty FullName; Test-Path -LiteralPath 'T-Tech'; Get-ChildItem -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\Inspiration' -Filter 'T-Tech UI screenshots - AI prompts.md' | Select-Object -ExpandProperty FullName (execute)","Editing files (edit): 02 Projects/Software/UI projects catalogue/T-Tech sample 1/README.md","Get-ChildItem -LiteralPath 'T-Tech' -Force -Recurse -File | Select-Object FullName; Get-ChildItem -LiteralPath '02 Projects\\Software\\UI projects catalogue' -Force -Recurse -File | Where-Object { $_.FullName -notmatch '\\\\app\\\\' } | Select-Object -ExpandProperty FullName; rg -n 'T-Tech UI sample 1 screens|All notes \\(Dataview\\)' '02 Projects\\Software\\_Shared\\UI library\\Inspiration\\Inspiration index.md' (execute)"]} -->
[Timestamp: 2026/11/28 14:54:34]

**user**: ive pasted the screenshot folder to the root
<!-- copilot-message {"notes":["02 Projects/Software/Shared/UI library/Components/BranchedMenu.md"]} -->
[Timestamp: 2026/11/28 17:33:14]

**ai**: I’ll locate the newly pasted screenshot folder, check all PNG names against the UI library attachment folder for collisions, and move the files whose names are free.I found the 18 screenshots, but the attachment folder path from the earlier instruction does not exist in this vault; this vault has `02 Projects/Software/Shared/...` (without the underscore). The first move attempt failed before moving anything. I’m using the existing shared UI library location now and will preserve every filename.Moved all 18 PNGs from the root `screenshots/` folder to [Attachments/ui-inspo](/C:/Users/PRINCE/Documents/GitHub/Obsidian%20Vault/Wayne/02%20Projects/Software/Shared/UI%20library/Attachments/ui-inspo/) with filenames unchanged. The folder’s existing location is under `Shared/UI library/Attachments`, without the underscores in the earlier path. No filename collisions were found, all PNG embeds in the prompts note now match files there, and the empty `screenshots/` folder was removed.
<!-- copilot-message {"tools":["Get-ChildItem -Force | Select-Object Name,Mode; rg --files -g '*.png' | Where-Object { $_ -notmatch '02 Projects/Software/_Shared/UI library/_Attachments/ui-inspo/' } (execute)","$src = (Resolve-Path -LiteralPath 'screenshots').Path; $dest = (Resolve-Path -LiteralPath '02 Projects\\Software\\_Shared\\UI library\\_Attachments\\ui-inspo').Path; $files = Get-ChildItem -LiteralPath $src -File -Filter '*.png'; $collisions = @($files | Where-Object { Test-Path -LiteralPath (Join-Path $dest $_.Name) }); if ($collisions.Count -gt 0) { $collisions | Select-Object -ExpandProperty Name; throw 'Name collision found; no screenshots moved.' }; foreach ($f in $files) { Move-Item -LiteralPath $f.FullName -Destination $dest }; Remove-Item -LiteralPath $src; \"Moved $($files.Count) PNG files; removed empty screenshots folder.\" (execute)","Get-ChildItem -LiteralPath '02 Projects\\Software\\_Shared\\UI library' -Force | Select-Object Name,Mode; Get-ChildItem -LiteralPath 'screenshots' -File -Filter '*.png' | Select-Object Name (execute)","Get-ChildItem -LiteralPath '02 Projects\\Software\\Shared\\UI library' -Force | Select-Object Name,Mode; rg --files '02 Projects\\Software\\Shared\\UI library' | rg 'Inspiration index\\.md|_Attachments' (execute)","Get-ChildItem -LiteralPath '02 Projects\\Software\\Shared\\UI library\\Attachments' -Force | Select-Object Name,Mode; Get-ChildItem -LiteralPath '02 Projects\\Software\\Shared\\UI library\\Attachments\\ui-inspo' -Force -ErrorAction SilentlyContinue | Select-Object -First 4 Name (execute)","$src = (Resolve-Path -LiteralPath 'screenshots').Path; $dest = (Resolve-Path -LiteralPath '02 Projects\\Software\\Shared\\UI library\\Attachments\\ui-inspo').Path; $files = @(Get-ChildItem -LiteralPath $src -File -Filter '*.png'); $collisions = @($files | Where-Object { Test-Path -LiteralPath (Join-Path $dest $_.Name) }); if ($collisions.Count -gt 0) { $collisions | Select-Object -ExpandProperty Name; throw 'Name collision found; no screenshots moved.' }; foreach ($f in $files) { Move-Item -LiteralPath $f.FullName -Destination $dest }; if ((Get-ChildItem -LiteralPath $src -Force | Measure-Object).Count -eq 0) { Remove-Item -LiteralPath $src }; \"Moved $($files.Count) screenshots.\" (execute)","$attachments = '02 Projects\\Software\\Shared\\UI library\\Attachments\\ui-inspo'; $note = '02 Projects\\Software\\Shared\\UI library\\Inspiration\\T-Tech UI screenshots - AI prompts.md'; $missing = @((Get-Content -LiteralPath $note -Raw | Select-String -AllMatches -Pattern '!\\[\\[([^]|]+\\.png)\\|' ).Matches | ForEach-Object { $_.Groups[1].Value } | Where-Object { -not (Test-Path -LiteralPath (Join-Path $attachments $_)) }); \"Missing embeds: $($missing.Count)\"; $missing; \"Moved files: $((Get-ChildItem -LiteralPath $attachments -Filter '*.png' | Where-Object { $_.Name -match '^(home|projects|services|checkout|system)-' }).Count)\"; Test-Path -LiteralPath 'screenshots' (execute)"]} -->
[Timestamp: 2026/11/28 17:33:14]