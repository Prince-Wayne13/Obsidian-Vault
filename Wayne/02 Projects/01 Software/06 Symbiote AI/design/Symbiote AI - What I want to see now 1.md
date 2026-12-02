# Symbiote AI: What I want to see now

*Written from Prince's point of view. The first visible milestone: version 1.0 draft, 2 December 2026. It belongs with the Design Document and uses its step names (S1, W1, P0, D0, L1).*

## What I want, in plain words

I want to start Symbiote **without typing a folder path**. It should find the places I have, ask me once, and then watch them by itself. If I point it at Downloads, it should analyse Downloads. The page I look at should show whatever is true right now, not a picture I coded by hand. And what it says should be honest: if it has no data, it says so.

I do not want to see the brain made prettier yet. I want it to **work**.

## This milestone covers

S1 Foundations, W1 Watcher with API and viewer shell, P0 Profile framework, D0 Downloads v0, and L1 Open loops. None of these needs the AI model, so I can see all of it before summaries and answers exist.

## The scenarios (do this, see that)

### 1. Start it with nothing typed
- **I do:** run `symbiote`.
- **I see:** it starts in the background, opens the viewer in my browser, and I never gave it a path.

### 2. It finds my places and asks once
- **I do:** open the viewer for the first time.
- **I see:** a list of places it found (Downloads, Documents, my Obsidian vault, any git repository), each with the reason it was suggested and **Watch** and **Skip** buttons. Nothing is watched until I press Watch. Skip is remembered. It does not offer AppData, Windows or Program Files.

### 3. Add a folder without typing a path
- **I do:** press **Add folder**.
- **I see:** a folder browser inside the page. I click through to the folder and confirm. The new place appears in the place switcher.

### 4. Put it on Downloads and it analyses Downloads
- **I do:** choose Downloads.
- **I see:** within a minute (even with thousands of files) a report: how many files and how much space, by kind and by age; duplicates and how much space they waste; leftover partial downloads; old installers; zip files sitting beside their extracted folder; my 20 biggest files; files I have not touched for 90 days; and a short list of proposed tidy-ups with the space each would free. It did not read what is inside any file. It only compared raw bytes to find exact duplicates, and it never opened the files whose names look sensitive.
- **I also see:** a separate line saying "files whose names look like IDs, receipts or statements: N (not read)" with the list visible only to me.

### 5. Drop it into a folder
- **I do:** place the program inside a folder and run it there.
- **I see:** that folder is suggested as the place, with one question to confirm. No path typed.

### 6. A change shows up live
- **I do:** save a note in my vault (and, as a test, save 20 files at once).
- **I see:** the change appears in the viewer within a few seconds, without reloading. A new file appears as a new item. The 20 files appear as **one** batch, and their heat is small, because a bulk save should not make everything look important.

### 7. A download in progress is not noise
- **I do:** download a large file.
- **I see:** nothing until it finishes. Then one entry, not a stream of changes.

### 8. The page is not hard-coded
- **I do:** add a new place, then change `hot_score` in the settings.
- **I see:** the new place shows up with no edit to the page, and the colours change after a reload. If I open the page's source, there are **no folder paths, no sample data and no thresholds** in it. When the background program is not running, the page says so and shows the one command to start it.

### 9. My overdue items, once each
- **I do:** open the loops panel, or run `symbiote today`.
- **I see:** *Romberg* (52 days overdue), *Units for every parameter must be checked* and *Know the parameters* (32 days), and the unanswered *Third taylor polynomial???* from "Ask sir". Each appears **once**, even though the course folders exist twice, with a note saying where else it appears. Each line shows the note and the line number it came from.

### 10. Heat behaves
- **I do:** search for a note once; open another four times; edit a third twice; leave a fourth alone.
- **I see:** the searched note is **not** lit; the opened and edited ones reach working memory; the untouched one cools. A note I have not touched for a year is cold.

### 11. It tells the truth
- **I do:** ask for something it cannot know (for example a grade estimate).
- **I see:** a clear message naming what is missing, not a guess. Any figure shown has a source I can trace.

### 12. It survives being stopped
- **I do:** close the laptop lid or stop the program in the middle of a batch, then start it again.
- **I see:** nothing lost. Changes made while it was off appear after it catches up.

## What the screen shows

| Area | Content |
| --- | --- |
| Top | Place switcher, Add folder, Find places, status of the program and of the model |
| Left | Open loops (today's list) |
| Centre | The memory view for the selected place (the existing 3D picture, fed by the API) |
| Right | The selected profile's report: Downloads report, or Generic summary |
| Bottom | Live feed of batches as they happen |

## What I do not want to see

- A folder path I have to type to make it work.
- Data, colours or thresholds written into the page.
- A single search making a note hot.
- A clock that stops at my last commit.
- Duplicate items from duplicate folders.
- A grade or any number it cannot show a source for.
- Anything it moved, renamed or deleted. (This milestone only proposes.)
- A file's content read when I did not allow it, especially IDs, receipts and statements.

## Not now

The mascot, extra viewer polish, summaries and answers (S2), the graph and spreading (S3), nagging notifications (N1), the School profile, the grade range and training.

## How I will check it (tick when true)

- [ ] `symbiote` starts with no arguments
- [ ] It suggested my vault and Downloads, and offered no system folders
- [ ] I added a folder from the browser panel without typing
- [ ] The Downloads report appeared, and a test proves no content was interpreted and no sensitive-named file was opened
- [ ] Sensitive-looking names were counted, not read
- [ ] Saving 20 files made one batch with small heat
- [ ] A partial download made no noise until complete
- [ ] The page source has no paths, data or thresholds
- [ ] Changing a setting changed the picture with no page edit
- [ ] The 3 overdue tasks and the "Ask sir" question each appeared once, with sources
- [ ] One search did not light a note; four opens or two edits did
- [ ] A note untouched for a year was cold
- [ ] Killing the program mid-batch lost nothing

## Things I still owe the design

1. Is the Dell on Windows? (Not needed for this milestone; needed at nagging.)
2. Which duplicate course folders are real? (Not needed until hygiene and School.)
3. Which 3D library does the current page use? (So the viewer shell keeps it.)
