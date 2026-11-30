---
type: project
branch: software
status: concept
started: 2026-11-30
---
# Study app (PDF reader + study coach)

## Claude brief
- Project: A PDF reader built for studying. It tracks how I read, schedules revision and breaks, helps me with a local AI, tests me, and works hand in hand with [[Camera companion]] so it knows when I am focused or tired while studying.
- Stack: Python core + local web UI (pdf.js reader served by FastAPI), SQLite + JSONL events, local AI via Ollama (shared with [[Symbiote blueprint]])
- Current state: idea only (from IDEAS.md: PDF viewer with screen-time and idle tracking, break scheduling, course modules and goals, AI helper, mock tests, paper and grade analysis)
- Constraints: offline-first and private, free tools, my study PDFs never leave my machine, GUI front end can change later
- Today's ask: define the study events and how this app talks to the Camera Companion

## Goal
Study smarter: read PDFs in an app that sees how I study, tells me what to revise and when, answers my questions about the material, tests me, and learns the best way for me to study.

## Done when
- I can open a PDF and the app records time per page, going back to pages, highlights and notes
- Combined with the camera data, each study session shows my focus and fatigue per subject
- It flags hard pages and schedules their revision
- I can ask the local AI questions about a PDF and get answers pointing to pages
- It generates a mock test from my material and records the result

## How it links with the Camera Companion
Two programs, one shared event stream (`events.jsonl`, same format as the Symbiote's).

```
Study App (reader)  --- page, dwell, highlights, quiz events --->
                                                                  events.jsonl --> Study coach
Camera Companion    --- focus, fatigue, posture, idle, mood ---->                      |
                                                                                       v
                                       insights, revision schedule, break nudges, daily study note
```

Neither needs the other to run. With only the reader you get reading stats; with only the camera you get work stats; together you get the real value: "how well did I actually study this page, and in what state was I?"

### Study events (shared format)
| Event | Fields | Source |
|---|---|---|
| `doc_open` / `doc_close` | doc, subject, course | reader |
| `page_view` | doc, page, seconds, scrolled_back | reader |
| `highlight` / `note_added` | doc, page | reader |
| `quiz_answer` | question_id, doc, page, correct, seconds | reader |
| `block_start` / `block_end` | subject, material | camera/coach |
| `focus_sample` | focus_pct, fatigue_score, posture, looking_at_screen | camera |
| `check_in` | energy 1-5, understood 1-5, tag | me (hotkey/voice/button) |
| `break` | start, end | either |

Time stamps line up, so any page view can be joined to the focus and fatigue samples recorded during it.

## What the combination makes possible
1. **Difficulty detection.** A page that takes 3x my usual time, gets re-read, or shows rising tiredness and frowning is marked "hard" and added to revision.
2. **Best study conditions.** After a few weeks: "Numerical Methods sticks best in 30-minute morning blocks", "your focus on long PDFs drops after 40 minutes", "quizzes right after reading score higher than the next day".
3. **Smart revision schedule.** Spaced revision of flagged pages and topics (for example after 1, 3, 7, 14 days) as a simple rule at first, adjusted by my quiz results later.
4. **Right task for my state.** Tired: review notes or flashcards. Fresh: new hard material or a mock test.
5. **Break guidance.** Break when focus falls or blocks run long, based on my own data, not a generic timer.
6. **Local AI helper.** Ask "explain this page", "summarise chapter 3", "what are the main formulas?". Answers cite page numbers. It uses the same memory engine as the Symbiote (a PDF reader adapter turns each page into searchable memory).
7. **Mock tests.** The AI writes questions from my material; results go back as events and feed the revision schedule. Wrong answers point to the pages to revisit.
8. **Goals and exam prep.** Courses and goals from my vault (for example the Numerical Methods checklist in 05 School) become targets: pages covered, topics scored, days to the exam.
9. **Daily study note.** At night the coach writes into the vault (05 School): what I studied, best and worst blocks, hard pages, tomorrow's plan.
10. **Later: grades.** Compare study patterns with exam and assignment results to see what really worked.

## Stack choices (free)
| Job | Choice | Notes |
|---|---|---|
| Reader | pdf.js (Apache 2.0) in a local web page | gives page, scroll and dwell events easily; GUI can be replaced later |
| Backend | FastAPI + SQLite | local only; the reader posts events to it |
| PDF text extraction | pypdf or pypdfium2 | permissive licences. PyMuPDF is excellent but AGPL: fine for personal use, check before sharing |
| Local AI | Ollama + Qwen3 (4B/8B) or Gemma 4 E4B | same as the Symbiote; embeddings with nomic-embed-text |
| Question answering | page-chunk retrieval + citations | pages are the memory nodes |
| Quiz | brain writes multiple-choice questions from page text; I verify a sample | small models can write wrong answers; show the source page |
| Revision scheduling | simple spaced-interval rule | upgrade later |

## Privacy and limits
- Study PDFs are often copyrighted; keep them local, never upload them for AI
- Camera and activity data stay local (same rules as [[Camera companion]])
- Generated quiz answers can be wrong: always show the source page and let me flag bad questions
- The coach gives no study advice until enough sessions exist; it shows its evidence and I rate each suggestion
- Upload limits and paid storage (from the original idea) are for a hosted version much later; not in scope now

## Status
phase:: Requirements
next:: Decide v1 reader: pdf.js in a local page, and write the event format into the shared SPEC
Docs:

## Slices
- [ ] S0: local server + pdf.js page that opens a PDF from a folder
- [ ] S1: log page_view, scroll-back, highlight and note events
- [ ] S2: simple stats: time per page, per document, per day
- [ ] S3: read Camera Companion's focus/fatigue events and join them to page views
- [ ] S4: study-block view: subject, focus, fatigue, check-in
- [ ] S5: difficulty detection + revision schedule
- [ ] S6: PDF adapter for the Symbiote memory + AI helper with page citations
- [ ] S7: mock tests from my material, results back as events
- [ ] S8: courses, goals and exam countdown linked to my vault
- [ ] S9: study coach nudges and daily study note
- [ ] S10: grade analysis; GUI polish; optional hosted version

## Open questions
- Reader: pdf.js in a browser page, or a desktop window later?
- Which course and PDFs do I use as the first test?
- Should flashcards be part of v1?

## Decisions log
| Date | Decision | Why |
|---|---|---|
| 2026-11-30 | Reader and camera share one event stream | Loose link; each works alone |
| 2026-11-30 | pdf.js reader in a local web page | Free, easy event tracking, GUI-neutral |
| 2026-11-30 | AI helper reuses the Symbiote's memory engine | One brain and memory for all my tools |

## Repo and links
- Related: [[Camera companion]], [[Symbiote blueprint]], [[AI Automation Pipeline]]

## Log
- 2026-11-30: created from the study app idea, linked to the Camera Companion
