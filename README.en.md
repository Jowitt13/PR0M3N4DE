# PR0M3N4DE

**[简体中文](README.md) | English**

> **A promenade through architectural reasoning.**

Architecture is never encountered all at once. It unfolds in movement, reveals itself in sequence, and speaks slowly through thresholds, returns, and revisions. PR0M3N4DE brings that sensibility back to the work before a final line is drawn: architectural reasoning itself should unfold along a path you can walk and inspect.

**Design is not an answer. It is a sequence of decisions.**

**Machine for order. Human for meaning.**

**Trace before trust.**

PR0M3N4DE does not try to replace the architect's decision. It preserves the path that makes a decision intelligible, challengeable, and worth carrying forward.

**The final option is not the whole design. The evolution is part of the design.**

> **Version & naming note.** The current public package is **`0.5.0`**, and the implemented Skill identifier remains `architectural-concept-design` (see [`dist/architectural-concept-design-0.5.0.zip`](dist/architectural-concept-design-0.5.0.zip) and its `.sha256` checksum). `PR0M3N4DE` is the public product identity; this README makes no silent rename of existing contracts, package identifiers, or historical release records. The legacy full-repo static manifest (`PUBLIC-DISTRIBUTION-MANIFEST.json`) and duplicate `README.zh-CN.md` have been retired; release checksums ship per archive on GitHub Releases.

---

## Why the Name

`PR0M3N4DE` borrows its name from the *promenade architecturale*: a building is understood through movement, shifting viewpoints, thresholds, and time rather than as a single static picture. Substituting `0`, `3`, and `4` for `O`, `E`, and `A` gives the project a distinct digital mark without dissolving into generic AI branding.

The same metaphor governs the tool. A design should not leap from a prompt straight to an opaque form; it should unfold through states, reasons, spatial operations, trade-offs, and revisions:

```text
State → Operation → State → Operation → State
```

PR0M3N4DE is an independent open-source project. It is not affiliated with Le Corbusier, Fondation Le Corbusier, or any architecture software vendor.

---

## v0.5.0: Back to the Drafting Table, Where Every Revision Counts

For too long, AI in early architectural design has offered only two extremes: a seductive rendering that collapses the moment you put a scale ruler to it, or a verbose essay that never lands on a plan.

In **`v0.5.0`**, PR0M3N4DE works toward a third path—**starting lightly in natural language, drafting on measurable metric geometry, and making the next revision genuinely inherit the last one.**

You no longer need to fill out thirteen formal fields before beginning. You can open with *"I have a brief and don't know where to start,"* study a single precedent, prepare a site visit, or generate two substantively different single-storey D1 block drafts inside a declared rectangular container. When you say:

> *"Keep Option A's entry and lock the lobby outline, borrow Option B's reading organization, widen the activity room a little, and leave the rest pending."*

It does not roll the dice and redraw the whole building from scratch. It holds the geometry you explicitly locked, recalculates areas, boundaries, overlaps, and circulation contacts from the same editable SVG source, pauses to ask whenever hard constraints collide, and leaves a clean path back to the previous valid draft.

---

## Start Where You Actually Are: 8 Independent Entry Points

These are not sequential gates to clear, but **eight independent ways into the work**, supporting **new construction, renovation, and mixed projects** (see [`SKILL.md`](skills/architectural-concept-design/SKILL.md)):

| Immediate work | Reference | Useful outcome |
| --- | --- | --- |
| Make sense of a brief / first step | [`brief-analysis.md`](skills/architectural-concept-design/references/brief-analysis.md) | Architectural reading of the brief, consequential gaps, a concrete first draft |
| Analyze a supplied precedent | [`concept-options-and-decisions.md`](skills/architectural-concept-design/references/concept-options-and-decisions.md) | Spatial operations, source vs. interpretation, transfer conditions & costs |
| Prepare fieldwork / synthesize site records | [`site-context-analysis.md`](skills/architectural-concept-design/references/site-context-analysis.md) | Executable visit checklist, or traceable site constraints & open questions |
| Organize program, areas, and circulation | [`program-area-and-circulation.md`](skills/architectural-concept-design/references/program-area-and-circulation.md) | Script-checked area totals, adjacencies, and movement structure |
| Generate or deepen concept & structural hypotheses | [`concept-options-and-decisions.md`](skills/architectural-concept-design/references/concept-options-and-decisions.md) · [`grid-core-height-hypotheses.md`](skills/architectural-concept-design/references/grid-core-height-hypotheses.md) | Drawable spatial moves, comparable grid/core/height hypotheses, trade-offs |
| Compare options, adopt parts, and revise | [`option-comparison-decision-handoff.md`](skills/architectural-concept-design/references/option-comparison-decision-handoff.md) | Substantive comparison and coherent partial adoption rechecked before deepening |
| Draft and continue a single-storey D1 plan | [`working-design-context.md`](skills/architectural-concept-design/references/working-design-context.md) · [`concept-layout-checks.md`](skills/architectural-concept-design/references/concept-layout-checks.md) | Editable metric SVG, same-source geometry/area checks, same-version revision & recovery |
| Apply an explicitly confirmed working habit | [`project-preferences.md`](skills/architectural-concept-design/references/project-preferences.md) | Project-local preferences you can inspect, correct, disable, or permanently forget |

> On renovation and mixed projects, the Skill keeps existing fabric, retention certainty, candidate interventions, and old/new interfaces explicit—calling a project "new-build" never erases a real retention constraint.

---

## Four Pillars of v0.5.0

### 1. Single-Storey D1 Rectangular Drafts & Same-Source Geometry Checks

For the first supported drawing slice—single-storey small public buildings inside a declared rectangular container—the model proposes dimensioned metric room blocks and circulation reserves, paired with a dual-track SVG workflow (editable source `*.editable.svg` and compiled glyph-path output `*.compiled.svg`; see [`svg-dual-asset-pipeline.md`](skills/architectural-concept-design/references/svg-dual-asset-pipeline.md)).

One geometry source drives the drawing, area table, and revision notes, verified independently by a read-only deterministic checker (never a black-box solver, never silently editing your drawing):

```bash
python skills/architectural-concept-design/scripts/check_concept_layout.py \
  <project>/revision.svg --width 24 --depth 18 --required S-001,S-002
```

The checker verifies required-space coverage, container bounds, zero positive-area overlap, positive-length shared-edge contact between every room and real circulation blocks, areas derived straight from the SVG, plus `--expect-sha256` source binding and attribute-level explicit geometric locks.

### 2. Project Memory That Neither Forgets Nor Oversteps

- **`DESIGN-CONTEXT.md` (Shared Working Design Basis)**: Like a living index sheet tucked beneath tracing paper, maintained on demand to record the active revision, factual basis, **adopted spatial relationships** separately from **explicit geometric locks**, and the hash binding each drawing to its check. Stale checks cannot be pinned onto a newer drawing; un-reread external edits are never falsely claimed as synchronized.
- **`DESIGN-PREFERENCES.md` (Confirmed Project Habits)**: Records an ongoing working or expression habit only when you explicitly ask it to remember. Current instructions always override past preferences; one-off dimensions or geometric locks stay in the design context. Preferences can be inspected, corrected, disabled, forgotten, or deleted without hidden resurrection, never build a cross-project profile, and never enter a public Skill release.

### 3. Epistemic Discipline & Architectural Specificity

PR0M3N4DE resists architectural clichés that carry no spatial consequence. *"Respond to the site,"* *"create rich spatial layers,"* or *"connect with nature"* are wishes, not testable design moves. Wherever evidence permits, an operation should connect along a concrete chain:

```text
Evidence → Constraint → Operation → Consequence
```

Records keep five epistemic levels distinct—**`PROVIDED`**, **`VERIFIED`**, **`INFERRED`**, **`ASSUMED`**, and **`PROPOSED`** (see [`brief-and-evidence.md`](skills/architectural-concept-design/references/brief-and-evidence.md) and [`evidence.schema.json`](skills/architectural-concept-design/references/evidence.schema.json)). A missing setback or ceiling height stays openly missing instead of being quietly promoted into fact.

### 4. Formal Discipline on Demand (Out of Your Way Until You Ask)

Alongside the lightweight natural-language workflow, the Skill preserves its stricter deterministic contracts for formal or teaching workflows when explicitly requested:

| Formal / optional capability | Purpose and boundary | Entry point |
| --- | --- | --- |
| Thirteen-field normalized brief ledger | Turns loose inputs into explicitly labelled `PROVIDED / UNKNOWN / MISSING` fields without inventing design content | [`normalized-brief-ledger.md`](skills/architectural-concept-design/references/normalized-brief-ledger.md) · [`normalize_project_brief.py`](skills/architectural-concept-design/scripts/normalize_project_brief.py) |
| Formal project-state package & staleness | Assembles and validates human-authored state packages, tracking dependencies and stale downstream records | [`project-state-assembly.md`](skills/architectural-concept-design/references/project-state-assembly.md) · [`assemble_project_state.py`](skills/architectural-concept-design/scripts/assemble_project_state.py) · [`validate_state.py`](skills/architectural-concept-design/scripts/validate_state.py) |
| Standalone area-schedule arithmetic | Deterministic local check of declared area tables | [`check_area_schedule.py`](skills/architectural-concept-design/scripts/check_area_schedule.py) |
| Guided teaching route | Stage cards and confirmed-choice flows for structured studio exercises; not forced onto ordinary work | [`student-workflow-routing.md`](skills/architectural-concept-design/references/student-workflow-routing.md) |
| Controlled source-access boundaries | Local source registry, request budgets, and fail-closed stop-on-denial discipline (no anti-bot bypass) | [`source-access-registry.json`](skills/architectural-concept-design/references/source-access-registry.json) · [`runtime-source-access-gate.md`](skills/architectural-concept-design/references/runtime-source-access-gate.md) |
| Optional experimental presentation handoff | Non-blocking experimental path; ordinary architectural design never requires a slide deck | [`state-only-presentation-handoff.md`](skills/architectural-concept-design/references/state-only-presentation-handoff.md) |

---

## Where It Stays Deliberately Honest

In architecture, restraint is harder than spectacle. PR0M3N4DE draws several lines it refuses to cross:

- **A shared edge is an adjacency intent, not a proven door.** Passing geometry checks confirms boundedness, zero overlap, and shared contact with circulation reserves; it does **not** certify building-code compliance, planning approval, fire egress, accessibility, daylight/acoustics, structural adequacy, cost, or constructibility.
- **Single-storey rectangular D1 is the current calculable slice, not all of architecture.** A layout container is not an approved site setback, and net room allocation is not gross building area; multi-storey vertical cores, complex terrain, and tectonic detailing still belong in dedicated architectural tools.
- **An AI draft adopted by a human remains honestly marked as an AI draft.** PR0M3N4DE amplifies human architectural judgment; it never signs your name to machine-authored work or selects options in your place.
- **Current verification scope is stated plainly.** While `v0.5.0` engineering checks, D1 geometry contracts, continuation rules, and clean-install packaging are verified, **independent architectural peer review is still pending**, real-user time-saving or completion advantages over `v0.4.0` remain unverified, and **Human Pilot is not performed (`HUMAN_PILOT_RESULT=not-performed`)**. PPT / WPS round-trip remains optional and experimental, with no Microsoft PowerPoint or Qwen Office compatibility claim.
- **Strict network & privacy boundaries.** No unrestricted scraping, no evasion of access controls, and no leakage of private project inputs, local preferences, or third-party media into public releases.

---

## Who It Is For

PR0M3N4DE is not a one-click answer generator for people without design judgment. It is built to sharpen, accelerate, and leave traces for the judgment you already bring:

```text
Architecture students  → make spatial reasoning visible and revisions grounded
Young architects       → accelerate brief analysis, option comparison, and local iteration
Experienced architects → preserve project memory, consistency checks, and decision trails
```

A good design instrument should grow more valuable as your architectural eye matures—not less.

---

## Further Along the Promenade: Future Direction (Not Implemented)

The longer horizon is a more legible architectural reasoning workspace. Everything below describes direction only and is **not implemented in `v0.5.0`**:

```text
Architecture State
        ↓
Design Grammar
        ↓
Hypotheses
        ↓
Design Operations
        ↓
Options
        ↓
Human Decision
        ↓
Geometry Operations
        ↓
SketchUp / Rhino / CAD / BIM
```

- **Design Grammar & general Design Operations**: recording spatial moves such as `Carve`, `Terrace`, or axis splits as structured state-to-state history with causes, consequences, and affected systems;
- **Focused Domain Packs**: pursuing **domain depth before breadth**, deepening one building type thoroughly before expanding, and avoiding premature model fine-tuning before workflows are grounded in real corrections;
- **Bounded visual & authoring-tool integrations**: exploring legible human review surfaces and tightly scoped SketchUp / Rhino / CAD / BIM integrations that preserve the same evidence and human-decision boundaries.

Each direction requires its own approved scope, contracts, tests, and release review.

---

## Installation, Local Checks & Project Map

Install directly from the packaged archive [`dist/architectural-concept-design-0.5.0.zip`](dist/architectural-concept-design-0.5.0.zip) (checksum in [`dist/architectural-concept-design-0.5.0.zip.sha256`](dist/architectural-concept-design-0.5.0.zip.sha256); installation details in [`release-installation.md`](skills/architectural-concept-design/references/release-installation.md)), or load `skills/architectural-concept-design/` into any Skill-capable AI coding or design client.

Ordinary design work requires no source checkout. To run the deterministic local checks with Python 3.13 (or locked `uv`):

```bash
uv sync --project skills/architectural-concept-design --frozen

# Check a single-storey D1 working SVG and derive areas/bounds/overlap
uv run --project skills/architectural-concept-design --frozen --no-sync python \
  skills/architectural-concept-design/scripts/check_concept_layout.py \
  <project>/revision.svg --width 24 --depth 18 --required S-001,S-002

# Check an explicit area schedule independently
uv run --project skills/architectural-concept-design --frozen --no-sync python \
  skills/architectural-concept-design/scripts/check_area_schedule.py \
  <area-schedule.json>
```

### Public Package Map

```text
LICENSE                                     # Apache-2.0 license for the public package
NOTICE                                      # Public distribution notice
CONTRIBUTING.md                             # Contribution & solo-maintainer merge guidelines
.gitattributes                              # Automatic UTF-8 / LF line-ending enforcement
dist/
├── architectural-concept-design-0.5.0.zip         # Installable v0.5.0 Skill archive
└── architectural-concept-design-0.5.0.zip.sha256  # Archive SHA-256 checksum
skills/architectural-concept-design/
├── SKILL.md                                # Concise natural-language workflow & 8-entry routing
├── references/                             # Architectural guidance, evidence, D1 checks & context specs
├── scripts/                                # Read-only layout checker, area checker, dual-SVG & packager
├── assets/                                 # Packageable local templates & static assets
├── pyproject.toml                          # Python runtime metadata (0.5.0)
└── uv.lock                                 # Locked runtime dependencies
```

> **License & privacy boundary**: Source code in the public package is licensed under [Apache-2.0](LICENSE); this grants no rights over excluded third-party content, user project inputs, or generated deliverables. Public distributions exclude private project records, user preferences, credentials, development fixtures, and all third-party source media.

---

PR0M3N4DE is a place to make architectural reasoning visible: not to make the architect disappear, but to make every line, lock, and return easier to inspect, challenge, and carry forward.

**Not only what architecture became, but how and why it became that way.**
