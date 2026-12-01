---
type: blueprint
project: Symbiote AI
status: planning
updated: 2026-11-30
---
# Symbiote Blueprint (pipeline, structure, scope, stack)

Companion to [[Symbiote AI]] and [[AI Automation Pipeline]]. Everything here is free and runs offline after setup.

## 1. Scope

### In v1 (build now)
- Drop it in any folder; it scans, summarises and builds a map of the place
- Living memory: vectors + graph + update rules (strengthen, decay, spread, correct)
- Offline daily work; event log so nothing is lost
- Answers questions about the place from its memory
- Read-only. It observes; it does not change files
- Command-line interface only

### Later (planned, not v1)
- Hands: safe file actions with approval (merges with the Automation Pipeline)
- GUI (any language, talks to the core over a local API)
- Online catch-up: teacher AI review + fine-tuning on a free cloud GPU
- Cloud places (Google Drive, GitHub) via adapters
- Extra readers: PDF, code, spreadsheets, images

### Out of scope
- Wandering the open internet by itself
- Running on microcontrollers (see portability)
- Anything that deletes, sends or buys without approval

## 2. Pipeline

```
SETUP (online, once)
  install Ollama -> pull brain + embedding model -> create profile
        |
PLACE IT
  scan -> read (adapter) -> summarise (brain) -> embed (vectors)
        -> build graph (nodes, edges, weights) -> write map.md
        |
DAILY (offline)
  watcher sees change -> event log line -> update rules adjust weights
  question -> vector search -> spreading activation -> brain answers
  correction from me -> weaken wrong path, strengthen right one
        |
CATCH-UP (online, optional, later)
  replay event log -> teacher reviews mistakes -> build training examples
  -> LoRA fine-tune (free cloud GPU) -> test vs old model -> keep if better
```

## 3. Software stack (all free)

| Job | Choice | Why |
|---|---|---|
| Language | Python 3.11+ | fastest to build and change |
| Model runner | Ollama | one install, local HTTP API on port 11434, any language can call it |
| Storage | SQLite (built into Python) | one file, works everywhere (Python, C#, C++, MicroPython host) |
| Vector search | numpy brute force first; `sqlite-vec` later | thousands of files need no special database |
| Graph | plain SQLite tables (nodes, edges) | portable; NetworkX only for analysis and visuals |
| File watching | `watchdog` | cross-platform |
| CLI | `typer` | simple commands |
| Data checks | `pydantic` | validates the shared formats |
| Local API (for GUI) | `FastAPI` | later; GUI in any language uses it |
| Tests | `pytest` | needed for the update rules |
| Versioning | git | undo for code, playbook and settings |
| Training (later) | Unsloth or Hugging Face `trl`, free Colab or Kaggle GPU | LoRA fine-tuning |

## 4. Models (free, open, offline)

Verified by search in Nov 2026; check exact tags with `ollama list` or the Ollama library before pulling, because tags change.

### Brain (reads, summarises, answers, picks tools)
| Your RAM | Pick | Notes |
|---|---|---|
| 8 GB | **Qwen3 4B**, or Phi-4-mini | about 3 GB; Qwen leads local models for tool calling in Docker's test |
| 16 GB | **Qwen3 8B** | best speed/accuracy balance for tool use in the same test |
| 16 GB+ or GPU | Qwen3 14B | more accurate, slower |
| Alternative | **Gemma 4 E4B / E2B** | Apache 2.0, built-in function calling and JSON output, designed for small devices |

Default plan: start with **Qwen3 4B** (or 8B if RAM allows). Keep Gemma 4 E4B as the second model to compare on my own test set. Models are swappable; the memory carries over.

### Embeddings (turn text into vectors)
- **Default: `nomic-embed-text`** (137M, about 274 MB, 8K input, Apache 2.0). Smallest, most widely used with Ollama.
- **Upgrade: `qwen3-embedding:0.6b`** (about 639 MB, 32K input, higher benchmark score, Apache 2.0) once v1 works.
- Rule: if I switch embedding model, all vectors must be rebuilt. Store the model name with every vector.

### Teacher (online phase only, later)
A larger open model or a cloud AI to clean summaries and write training examples. Choose later. Privacy rule: send only folders I approve. Check the teacher's terms of service before training on its output.

## 5. Project structure

Code project:
```
symbiote/
  README.md
  pyproject.toml
  docs/
    SPEC.md            <- the language-neutral formats (see section 6)
    update-rules.md
  src/symbiote/
    cli.py
    core/
      config.py        settings, model names
      events.py        event log writer/reader
      memory.py        SQLite: nodes, edges, vectors
      graph.py         strengthen, decay, spread, correct
      brain.py         talks to Ollama (chat + embed)
      scanner.py       walks a place
      watcher.py       live changes
      answer.py        question -> retrieval -> brain
    readers/
      base.py          Reader interface
      generic.py       any folder (names, types, dates, similarity)
      markdown.py      wikilinks, tags, frontmatter
    tools/             (later) safe actions with approval
    api/               (later) FastAPI for the GUI
  tests/
  eval/
    testset.jsonl      fixed questions with right answers (never trained on)
```

What gets created inside each place it is dropped into:
```
<place>/_symbiote/
  config.json          which models, which settings
  memory.db            SQLite: nodes, edges, weights, vectors
  events.jsonl         append-only log of everything it saw and did
  corrections.jsonl    my fixes
  map.md               "what I found here" (readable, Obsidian-friendly)
  journal/             daily "what I learned" notes
  playbook.md          lessons it follows (editable by me)
  versions/            snapshots of settings and playbook for rollback
```

## 6. Portability (Python now, C#/C++/MicroPython later)

The trick: **the formats and the model API are the standard, not the Python code.**
- Ollama's local HTTP API works from any language
- `memory.db` is a normal SQLite file; C# and C++ can read it directly
- `events.jsonl`, `corrections.jsonl`, `config.json` are plain text JSON
- `docs/SPEC.md` defines the table layouts, event fields and update-rule formulas, so another language can re-implement the core and read the same profile
- The GUI (any language) calls the Python core through the local API, or reads the same files

Honest limits:
- **C# / C++:** straightforward. Rewrite only the parts that need speed (scanner, vector search, update rules) and keep Python for the rest if you like.
- **MicroPython:** microcontrollers cannot run the brain or the graph. A MicroPython device would act as a **sensor/adapter**: it writes events to a log and sends them to a symbiote running on a PC or Raspberry Pi, which does the learning.
- Keep Python dependencies few and pure so the code stays easy to port.

## 7. Memory design (v1 minimum)

SQLite tables:
- `nodes(id, kind, name, path, summary, embedding_model, vector, created, last_used)`
- `edges(src, dst, kind, weight, last_used)` where kind is: lives_in, links_to, similar_to, used_with
- `events(id, time, type, detail)` mirrored from `events.jsonl`

Update rules (numbers are settings, tuned on the test set):
- Strengthen: `w = w + 0.1 * (1 - w)` when two nodes are used together
- Decay: `w = w * 0.99` per day; below 0.05, archive the edge (never silently delete)
- Spread: activation passes to neighbours in proportion to weight, 2 to 3 hops
- Correct: wrong path edges drop sharply; the edge I point to rises

## 8. Self-improvement (staged, always tested)
1. Tune settings (rates, thresholds) automatically; keep only if the test set improves
2. `playbook.md` lessons, edited by me or the teacher, read before each task
3. Fine-tune on approved reasoning and my corrections (later)
4. Preference training from approvals vs rejections (much later)

Rules: one change at a time, fixed test set, version everything, easy rollback. Do not let it learn only to please me; the test set has right answers.

## 9. Roadmap (slices)
- [ ] S0: install Ollama, pull `qwen3:4b` (or 8b) + `nomic-embed-text`, time a prompt and an embedding
- [ ] S1: scanner + generic reader -> `map.md` for the vault
- [ ] S2: summaries + embeddings stored in `memory.db`; answer questions
- [ ] S3: graph edges + spreading activation retrieval
- [ ] S4: event log + watcher
- [ ] S5: update rules + corrections + tests
- [ ] S6: second place (messy folder) with unchanged core = proves "universal"
- [ ] S7: write `docs/SPEC.md` freezing the formats
- [ ] S8: local API + hands (pipeline tools with approval)
- [ ] S9: online catch-up and first fine-tune

## 10. Risks
- Small-model summaries can be wrong: corrections and re-reads fix them
- Update rules can drift: test set, reset button, snapshots
- Private data in logs: filter before anything leaves the machine
- Scope creep: finish S1 to S6 before any GUI or training

## 11. Open questions
- Laptop RAM and GPU (decides 4B vs 8B)?
- Which second place first: messy downloads folder or a code repo?
- Which teacher model for the online phase?
