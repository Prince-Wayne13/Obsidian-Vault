---
type: project
branch: software
status: concept
started: 2026-11-30
---
# Camera companion (gestures + face + voice + personality data)

## Claude brief
- Project: A local program that uses the laptop camera and mic to (1) control the screen with hand gestures and simple voice commands, (2) recognise my face for a laptop lock/unlock convenience, (3) learn how I work, and (4) collect data on how I look, act and feel to feed a future personality model.
- Stack: Python, OpenCV, MediaPipe (hands, face landmarks/blendshapes, pose), Vosk or faster-whisper for voice, OpenCV YuNet + SFace (face), pynput/pyautogui (control), psutil + OS window APIs (context), SQLite + JSONL logs
- Current state: idea only
- Constraints: 100% local and offline, no video or images saved by default, everything tweakable while running, kill switch always available
- Today's ask: prove the camera + hand tracking loop works on my laptop

## Goal
A camera companion that lets me control the screen by hand, recognises me, and builds an honest picture of how I work, with every threshold adjustable live.

## Done when
- I can move the cursor and click with my hand, with an "arm" gesture so it never acts by accident
- It recognises me and ignores other faces
- It logs a daily work summary (present time, focus periods, breaks, apps used) with no images stored
- After about 2 weeks of use and ~30 labelled blocks, it shows my best hours and fatigue pattern, and gives guidance I can rate as useful or not
- I can change thresholds while it runs and see the effect immediately

## Modules (gestures, face, work awareness, voice, personality data)
### 1. Gesture control
- Hand landmarks: MediaPipe Hands (21 points per hand)
- Gestures: index finger point = move cursor; pinch = click; two-finger scroll; open palm = pause; fist = disarm; custom ones added in config
- Safety: must show an "arm" gesture first; kill-switch hotkey; smoothing to stop jitter; optional dry-run that only shows what it would do
- Control library: pynput or pyautogui

### 2. Face recognition
- Detect + recognise with OpenCV YuNet (detector) and SFace (recogniser), both Apache 2.0 and free
- Enrol me from a handful of photos taken in different light; store only the numeric face embeddings, not photos
- Uses: lock screen when I leave or an unknown face appears; "welcome back" trigger; ignore gestures from anyone else
- Honest limit: a normal webcam cannot tell a real face from a photo or video of it. Treat this as a convenience, NOT as security. It must never replace my real password or Windows Hello.

### 3. Work awareness
Camera signals (all computed live, frames discarded):
- Present or away, time at desk
- Head pose and rough gaze direction (looking at screen or not)
- Posture (MediaPipe Pose): slouching, leaning in
- Blink rate / eyes closed (tiredness signal)
Laptop signals:
- Active app and window title, time per app
- Idle time (no mouse/keyboard activity)
- Keyboard and mouse activity COUNTS only. Never record what is typed.
Output: a daily summary, e.g. focused periods, breaks, long sitting, app time, tiredness hints.
Expression data (for the future personality model): see "Personality data" below.

## 4. Voice commands (simple, offline)
- Speech to text: **Vosk** (Apache 2.0, tiny offline models, fast on a laptop) to start; **faster-whisper / whisper.cpp** (MIT) tiny or base model if I want better accuracy
- Wake word (so it is not always acting on everything it hears): openWakeWord, or just a hotkey / "arm" gesture at first. Check the licence on pretrained wake word models; fine for a hobby project
- Commands: start as a plain list ("open browser", "lock screen", "pause gestures", "start focus timer", "what time is it"), matched by keywords. Later the local brain model from the Symbiote turns free speech into actions
- Optional voice reply: **Piper** TTS (MIT), offline
- Safety: only act on commands after the wake word; confirm risky ones ("lock screen? yes/no"); never record audio to disk by default
- Voice features (pitch, loudness, speaking rate) can be logged as numbers for the personality data. Never the audio itself unless I turn it on.

## 5. Personality data (to feed another model later)
Goal: collect an honest, labelled record of how I look, act and feel, so a later model can learn "me".

What gets recorded (numbers, not media):
- **Expression:** MediaPipe Face Landmarker outputs ~52 "blendshape" scores per frame (smile, brow raise, brow down, jaw open, eye blink, squint...). Store these raw numbers over time. This is better training data than a guessed emotion label, because labels can be derived later and re-derived with better models. A rough emotion guess (HSEmotion or similar) can be stored beside it, marked low-confidence.
- **Appearance ("how I look"):** face embedding (numbers), plus an optional text profile of visible traits (glasses, hair, beard, clothing) from a small local vision model, updated occasionally.
- **Behaviour:** posture, presence, focus periods, gesture habits, app use, voice features, time of day.
- **Ground truth (the important part):** a quick self-check-in ("how do I feel? 1 to 5 / tag") through a hotkey or voice ("log mood: tired"). Without labels from me, a personality model only learns what the camera guesses, not what I actually felt.

Storage: one row per few seconds in SQLite plus JSONL events, so it is tiny and easy to export for training.

Honest limits:
- Face expressions are noisy and do not always match real feelings (a neutral face while stressed is common). Treat every emotion estimate as a rough signal, weighted by my own check-ins.
- A "personality model" is a long-term goal. It needs weeks or months of data first; the collector is the part to build now.
- Personality data is very personal. Keep it local, encrypted at rest, with an export and a delete-everything command.

## Windows (Dell) setup notes
Confirmed: Windows laptop, Dell, working microphone.
- Python 3.11 or 3.12 in a virtual environment (check MediaPipe's supported versions before installing)
- Camera: OpenCV with the DirectShow backend (`cv2.VideoCapture(0, cv2.CAP_DSHOW)`) usually opens faster and more reliably on Windows. If the picture is black or wrong, try index 1: some Dell laptops expose an infrared (Windows Hello) camera as a separate device
- Windows Settings > Privacy & security > Camera and Microphone: allow desktop apps
- Lock screen: `ctypes.windll.user32.LockWorkStation()` (no extra library)
- Active window: `win32gui.GetForegroundWindow` (pywin32) or ctypes
- Idle time: `GetLastInputInfo` through ctypes
- Cursor/keys: pynput or pyautogui. Some apps running as administrator ignore a normal-privilege program's input
- Microphone capture: `sounddevice`, then Vosk or faster-whisper
- Ollama has a Windows installer (needed later for the Symbiote)
- Dell Optimizer or other Dell camera software can grab the camera or add presence features; if the camera is "in use", check it

## 6. Learn-me coach (optimise my work time)
Main purpose: learn how I work, when I am tired, and what helps, then guide me to do my projects better.

### What it learns, step by step
1. **Work blocks.** It cuts my day into blocks: one block = a stretch on one project/app without a long gap. The project is guessed from the active app and window title (file or folder names like Fuel App, T-Tech) and later from the Symbiote's map of my vault. I can correct the guess with a hotkey or voice ("project: T-Tech").
2. **Per-block measurements** (all computed from signals already collected):
   - Focus: share of the block I was present, looking at the screen, and not idle
   - Fatigue signs: blink rate up, eyes closing longer, head dropping, slouching, slower typing/mouse rhythm (activity counts only)
   - Switching: how often I changed apps (a distraction signal)
   - Posture time: how long I sat slouched or too close
   - Expression numbers and voice features (from section 5)
   - Time of day, how long since my last break, how long I had been working
3. **My own labels (ground truth).** After a block, or at end of day, a 5-second prompt by hotkey or voice: energy 1-5, "how productive was that?" 1-5, optional tag ("stuck", "flow", "bored"). The camera can estimate tiredness, but only my labels say what actually happened.
4. **Patterns, from simple to smart:**
   - Averages first: focus and energy by hour of day, by weekday, by project, by block length, by minutes since break
   - Then comparisons: "blocks after a 10-minute break scored higher than blocks without one"
   - Later: a small model that predicts "likely to be tired in 20 minutes" and "best project for right now"

### What it tells me (the guidance)
Short, specific, evidence-backed. Examples of the kind of message:
- "You usually fade about 50 minutes into Fuel App sessions. A break at 45 would fit."
- "Your focus is highest 9:00 to 11:30. T-Tech design work scored better then than after 15:00."
- "Tired signs are up and you have been slouching 20 min. Switch to easy tasks (inbox sort, notes) rather than coding."
- "You switched apps 14 times in the last 10 minutes. Want a focus timer?"
- End-of-day summary written into the vault by the Symbiote: what I worked on, best and worst blocks, one suggestion for tomorrow.
- Weekly review: trends, what changed, which suggestions I accepted and whether they helped.

### How guidance is delivered
- Quiet by default: a small notification or a voice line, never blocking the screen
- Limits: no more than a few nudges per hour; I can snooze or mute
- Every suggestion shows its evidence ("based on 18 blocks over 3 weeks") and has a thumbs up or down; the ratings feed back into what it suggests next
- Tunable live like the rest: thresholds for tiredness, nudge frequency, quiet hours

### Honest rules for the coach
- Needs data first: no advice until enough blocks exist (start with at least 2 weeks and ~30 labelled blocks); before that it only records and shows charts
- Correlation is not cause: "I score better after breaks" may just mean breaks happen at good times of day. Suggestions are experiments to try, not facts. It can run small A/B tests on itself ("try 45-minute blocks this week")
- Tiredness from the camera is a rough signal; it gets weighed against my own energy ratings
- This is a productivity helper, not a medical tool. If it keeps seeing heavy fatigue or a poor sleep-like pattern, the advice is plain: rest, sleep, speak to a professional if it persists
- Always local, always viewable, deletable

### Data stored per work block (one row)
`start, end, project, project_confidence, focus_pct, app_switches, blink_rate, eyes_closed_pct, slouch_pct, activity_count, minutes_since_break, hour, weekday, energy_self, productivity_self, tags`

## 7. Study mode (link to the Study App)
The coach works hand in hand with [[Study app]], the PDF reader and study tool.
- The reader sends events: which PDF and subject, time per page, going back to earlier pages, highlights, quiz results
- The camera adds focus, fatigue, posture and my energy check-ins for the same moments
- Both write to the same `events.jsonl`, so every page view can be joined to how focused or tired I was while reading it
- Study blocks become a type of work block: subject and material take the place of project
- Extra study guidance: hard-page detection, spaced revision, "tired: review notes, fresh: new material or mock test", break timing from my own data
- The Study App can run without the camera (reading stats only) and the camera can run without the Study App (work stats only)
- Event formats are listed in [[Study app]] and should be frozen in the shared SPEC

## Architecture
```
camera -> frame grabber (own thread) -> detectors (hands / face / pose)
       -> smoothing + gesture state machine -> actions (mouse, keys, lock)
       -> events (JSONL) -> daily summary
config.json (hot reloaded) <- live tuning window / later GUI
```
- Process frames at 15 to 30 FPS; skip frames if the CPU is busy
- Frames are never written to disk unless I turn on a debug capture
- A visible indicator shows when the camera is on

## Runtime tweaking (the "adjust while it runs" part)
- `config.json` is watched and reloaded instantly
- Debug window with sliders (OpenCV trackbars): smoothing, pinch distance, cursor speed, face match strictness, away timeout
- Overlay mode draws the hand skeleton and face box so I see what it sees
- Later: proper GUI, calls the same config

## Connection to the Symbiote
The Camera Companion is a **sensor adapter** for [[Symbiote blueprint]]: it writes events to `events.jsonl` ("focused 40 min on Fuel App", "left desk"), and the Symbiote can learn my work patterns and connect them to projects. Keep the event format the same as the Symbiote's.

## Privacy rules (non-negotiable)
- All processing local, no cloud, no network access needed
- Face data is numbers only, stored encrypted or in a protected folder, deletable with one command
- No keystroke content, no screenshots, no video saved by default
- Only my face is enrolled; anyone else is ignored, not stored
- If shared or used by others, get their consent first

## Status
phase:: Requirements
next:: S0: run s0_camera_test.py, note the FPS and which camera index works
Docs:

## Slices
- [ ] S0: open the camera, show live video, measure FPS
- [ ] S1: hand tracking with skeleton overlay
- [ ] S2: cursor movement + pinch click + arm/disarm gesture + kill switch
- [ ] S3: gesture config file + hot reload + tuning sliders
- [ ] S4: face enrolment and recognition
- [ ] S5: presence lock and ignore-other-faces
- [ ] S6: context logging (active app, idle time, activity counts)
- [ ] S7: posture, head pose, blink signals
- [ ] S8: daily work summary
- [ ] S9: events into the Symbiote
- [ ] S10: expression capture (blendshapes) + mood check-in hotkey
- [ ] S11: voice commands (offline STT, keyword matching, wake word or hotkey)
- [ ] S12: appearance profile + export of personality dataset
- [ ] S13: work-block detector (start/end, project guess, manual project tag)
- [ ] S14: per-block metrics (focus, fatigue signs, switches, posture) + energy/productivity check-in
- [ ] S15: charts and averages (best hours, by project, after-break effect)
- [ ] S16: guidance engine: evidence-backed nudges, thumbs up/down, mute and limits
- [ ] S17: daily note and weekly review written into the vault (via the Symbiote)
- [ ] S17b: study mode: share events with the Study App
- [ ] S18: predictive model ("tired soon", "best project now"), self A/B tests
- [ ] Later: GUI, custom gestures trained from my own samples

## Open questions
- Which language for voice commands (English only to start?)
- Laptop CPU/RAM: can it run camera + models at 30 FPS? (S0 measures this)
- Laptop CPU and RAM: can it run camera + models at 30 FPS?
- Gestures first or face recognition first?

## Decisions log
| Date | Decision | Why |
|---|---|---|
| 2026-11-30 | Everything local, no images stored | Privacy; camera data is sensitive |
| 2026-11-30 | Face recognition is convenience, not security | Webcams are easy to fool with photos |
| 2026-11-30 | Record raw expression numbers (blendshapes) + my own mood check-ins, not just guessed emotion labels | Better data for a future personality model; labels can be re-derived |
| 2026-11-30 | Main goal: learn how I work and guide me to optimise work time | Core value of the project; everything else supports it |
| 2026-11-30 | Coach stays silent until enough labelled data exists; suggestions show evidence and are rated | Avoid confident advice from too little data |
| 2026-11-30 | Voice commands offline with Vosk/whisper, wake word or hotkey | Free, private |
| 2026-11-30 | Log activity counts, never keystroke content | Privacy |

## Repo and links
- Related: [[Symbiote blueprint]], [[Study app]]

## Log
- 2026-11-30: created
