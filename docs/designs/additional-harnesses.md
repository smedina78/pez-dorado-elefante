# Additional coding-agent harness support

- **Author:** [@n3wth](https://github.com/n3wth)
- **Status:** Proposal. Maintainer scope approval and design review pending.
- **Date:** 2026-10-24
- **Tracking:** [Cursor #145](https://github.com/smedina78/pez-dorado-elefante/issues/145), [OpenCode #146](https://github.com/smedina78/pez-dorado-elefante/issues/146), [Copilot CLI #147](https://github.com/smedina78/pez-dorado-elefante/issues/147)

## Problem and goals

PDE needs more than a host that can discover SKILL.md files. Reviewers must
read shared personas and standards, run in fresh contexts, and produce auditable
results. Copying skills alone can leave relative resource paths broken.

Pilot: extend the shared PDE workflow to OpenCode CLI only. Cursor (#145) and
Copilot CLI (#147) are deferred inquiries; each requires its own scope decision
after OpenCode pilot evidence exists. The default mechanism is whole-plugin
install plus a general-purpose subagent reading the shared `agents/` personas;
native named adapters are evaluated only where a pilot probe demonstrates added
enforcement. Verify installation, workflow, and isolation separately for the
pilot. No draft implementation PR is prepared before this design is approved
and merged.

This proposal changes no runtime behavior and establishes no support claim.
Pilot distribution is the whole-plugin tree at the root `plugin.json` version,
identified by git SHA. The packaging and release stack in #135, #136, and #137
and the common evidence schema in #112 are support-claim gates, not pilot
prerequisites. No implementation PR (draft or otherwise) is prepared before
maintainer scope approval and design approval merge this document. Pilot
implementations afterward do not by themselves establish host support or
satisfy live verification.

## Scope

Goals:

- Install skills, personas, standards, and required guides as one package.
- Preserve brainstorm, draft, review, human approval gates, and file artifacts.
- Start fresh reviewers with read-only access; where a host cannot enforce
  it, reviewers are instruction-restricted only and the host is labelled
  experimental.
- Record installation, workflow, and isolation outcomes separately.
- Reuse existing scenarios and integration fixtures, including the per-host
  verifiers already in the tree (see Shared checks). Extracting a common
  runner/schema under #112 is a support-claim gate, not a pilot prerequisite.
- `pde-bootstrap` is discoverable on the pilot host but its worker/scout
  delegation is outside adapter scope; discovering seven skills does not claim
  bootstrap delegation works. The pilot claim covers brainstorm, draft, and
  review.

Non-goals:

- A generic harness registry, transport, compatibility service, or orchestration framework.
- Forking canonical skill or persona text for each host.
- Claiming support for Copilot in VS Code, Cursor cloud agents, or other surfaces
  based on a successful CLI or local IDE run.
- Implementing Cursor local Agent or Copilot CLI adapters in this pilot; #145
  and #147 each require a separate scope decision after OpenCode pilot evidence.
- Assessing or implementing Grok Bot support; that assessment is owned by #145
  alone and produces its own report.
- Paid tests in ordinary CI, provider-policy workarounds, or marketplace publication.
- Implementing Hermes, OpenClaw, or Delta here. #116 and #119 own that work.
- Factory Droid or Pi support in this iteration.

## Existing components and ownership

The shared behavior remains in skills/, agents/, resources/, and the host guides.
See [harnesses](../harnesses.md) and [testing](../../TESTING.md).

Each host contributor maintains the adapter, installation guide, offline checks, and live test records. A maintainer approves the scope. The maintainer also decides whether the test records justify a support claim. The human user approves designs and other required workflow steps. Actor
allocation: maintainer — scope, implementation merge, support claim; human
user — in-session workflow gates; host contributor — adapter, guide, and test
records; pilot operator — the one authorized live run and its records.

Adapters may define how the host finds the plugin and its resources.
They may also define delegation instructions and tool restrictions. They must read shared persona
text rather than maintaining a second copy of its review rules.

In this document, *selected* means declared in the host manifest; *installed*
means copied into the host's package location; *entry skills* are the
`skills.paths` registrations exposing canonical skills; *entry agent* is the
host's primary dispatch profile. Installation guides are `docs/cursor.md`,
`docs/opencode.md`, and `docs/copilot.md`; each adapter change updates its
guide in the same change.

Shared-text decision: the entry reads of the shared skills that route
Codex/Claude readers are extended with an OpenCode route to `docs/opencode.md`.
No other canonical skill or persona text changes for the pilot. Routing lives
in the shared entry reads plus the delegation table in
[`harnesses`](../harnesses.md), not in per-host skill forks.

## Architecture and data flow

1. The host installs a PDE candidate into its native package location.
   `PDE candidate` means the whole-plugin tree at the root `plugin.json`
   version, identified by its git SHA. The terms package, tree, implementation,
   and artifact in this document all mean the candidate. For the pilot the
   default install is the whole-plugin tree; reviewers read personas and
   standards only below that installed root.
2. The orchestrator loads the shared skill and resolves resources from that package.
3. Each reviewer starts with a fresh conversation. Its task contains the persona
   location, target artifact, required standards, and necessary source paths.
4. The reviewer reads those resources and returns findings through the host's
   result mechanism. It does not receive the parent's conversation,
   rationale, memory, or unrelated reviewer findings. Pass prior reports only
   when explicitly required by the canonical stage and listed as inputs.
   Stage 8, for example, requires Stage 5's `zoom_out_report.md`.
5. The orchestrator waits for all expected completions, identifies failures,
   writes the reports, and stops at the existing human approval gates.

Canonical skills are normative for dispatch shapes, stage checkpoints, and
pause/resume; adapters supply only host deltas (dispatch tool name and
entry-guide pointer). Use direct dispatch by the primary agent when nested
delegation is unavailable. A missing reviewer must not be represented as a
passing review. Report the incomplete stage with the exact message `Pez
Dorado review unavailable: this host cannot dispatch fresh-context reviewers.
Stopping; no in-context simulation performed.` and ask the user how to
proceed. Defer selective retries until the pilot actually requires them;
preserved stage reports are the resume state.

Reviewers operate read-only where the host enforces it; where it cannot,
they are instruction-restricted only and labelled experimental. Drafting and
report-writing roles write only their named artifacts in the workspace. Do
not globally weaken host permissions to make installation or delegation
succeed.

A fresh conversation alone does not prove reviewer isolation. Host-injected
instructions, memory, MCP access, and shared workspace files must be assessed
separately. Context isolation is not filesystem or process isolation.
Assess whether a reviewer can access unrelated reports through the shared
filesystem. An instruction to avoid them does not establish enforced isolation.
Record unknown native isolation as unverified, never as a passing result.

### Human approval gates

Preserve the gates defined in the canonical skills:

- [Brainstorm](../../skills/pde-brainstorm/SKILL.md): confirm readiness before Pez Dorado dispatch, then approve the brief before handoff.
- [Draft](../../skills/pde-draft/SKILL.md): confirm the intake and obtain approval to draft. Approve each section. Confirm the destination when none was supplied.
- [Review](../../skills/pde-review/SKILL.md): select the preset when none was supplied. Preserve its required stage checkpoints and pause/resume choices.
- [Resolve](../../skills/pde-resolve/SKILL.md): present proposed fixes and contested findings before applying edits approved by the user.

Canonical skills are normative for gate wording and invariants (including
one-question, sole-tool-call gates); the summaries above are pointers, not
replacements. Use plain chat when the host has no structured question tool,
preserving the canonical invariants in chat form. Wait for the human response
wherever the selected workflow requires one. A noninteractive fixture's
advance approval does not verify an interactive pause.

## Detailed Implementation Plan

Baseline: this design proposes no new runtime files for the pilot. Adapter
artifacts already in the tree — `adapters/opencode/install.py`,
`.cursor-plugin/` (manifest, seven agents, routing rule), `com.github.copilot/agents/`
(eight profiles), `docs/cursor.md`, `docs/opencode.md`, `docs/copilot.md`, and
the per-host unit tests — are **Modify/Verify**. `skills/`, `agents/`, and
`resources/` are read-only inputs except for the shared-text routing decision
above. Offline discovery results live in `TESTING.md` harness records, not in
this design.

Pilot steps, in order, each leaving a verifiable state:

1. Offline checks: `pytest tests/unit/test_cursor.py tests/unit/test_opencode_adapter.py tests/unit/test_copilot_adapter.py -v` — manifest, persona-map, and permission assertions pass.
2. OpenCode whole-plugin install at the candidate SHA; verify installed
   resource paths and persona reads resolve below the installed root (not a
   workspace checkout), using the fallback mechanism.
3. One authorized live pilot run (see Validation and release gates): bounded,
   simulated approvals, denial/pause probes only for claimed properties, with
   actual calls, wall-clock time, and cost recorded.
4. Record installation, workflow, and isolation outcomes separately in the
   `TESTING.md` harness record. Support-table changes follow only from that
   record and the checklist in [`harnesses`](../harnesses.md).

### Host adapter plans

| Host | Proposed mechanism | Required evidence |
| --- | --- | --- |
| Cursor local Agent (deferred, #145) | Native plugin package and custom subagents using `readonly: true` and `permissionMode: readonly` (registration requires both). Reuse shared persona files through thin adapter prompts. | Verify installed resource paths, enforcement of read-only permissions, host completion records, and what context the child receives. |
| OpenCode CLI (pilot) | Default: whole-plugin install + general-purpose subagent fallback. Candidate native mechanism: OpenCode 1.18.29 V1 configuration with native commands, skill aliases, and JSON agent definitions (`read`/`glob` allowed; `grep` and MCP reads denied). Install the complete PDE tree before exposing entry skills. | Verify fallback dispatch and persona reads first; verify native `task` dispatch, `permission` enforcement, isolated child sessions, and package-relative reads only if the native mechanism is claimed. |
| GitHub Copilot CLI (deferred, #147) | Verified offline path: `--plugin-dir` with a complete checkout kept for the session, plus custom agent profiles with an explicit tool allowlist (`include-custom-instructions: false` for reviewers). Persistent installation (`copilot plugin install`) is unverified on 1.0.82. | Verify the mounted-checkout layout, child context, shared persona reads, tool denial, and reliable result collection. |

Confirm native plugin manifests and paths against the selected host version.
Do not assume Claude-compatible syntax guarantees equivalent behavior. Where
the table above and a host paragraph below differ, the host paragraph governs.

The Cursor candidate targets CLI `2026.10.01-e373342` for offline discovery.
Its `.cursor-plugin/plugin.json` selects `skills/`, `.cursor-plugin/agents/`,
and `.cursor-plugin/rules/`. Each reviewer declares `readonly: true` and
`permissionMode: readonly`. The pinned CLI loader requires the latter to
register read-only permissions. Offline discovery results (seven skills,
seven reviewers, one active routing rule) are recorded in `TESTING.md`
harness records for the pinned candidate. Native enforcement remains
unverified.

The OpenCode pilot uses the general-purpose fallback by default. Its
candidate native mechanism targets version 1.18.29 and the V1 interface and
is claimed only if pilot probes demonstrate added enforcement.
It generates a separate `opencode.json` with `agent`, `command`, and
`skills.paths` entries. Reviewers use `mode: subagent` and `permission` rules
that permit local `read` and `glob` and explicitly deny `grep`, because grep
searches bypass host read rules and could expose `.env` files
(`adapters/opencode/install.py`, `docs/opencode.md`). MCP resource reads
must be denied explicitly because V1 maps those tools to `read` permissions.
The primary agent uses
`task` with a registered `subagent_type` and omits `task_id` for fresh reviews.
Offline acceptance and seven-skill discovery for this configuration are
recorded in `TESTING.md` harness records. Runtime enforcement and context
isolation remain unverified.
Do not combine this mapping with V2 `subagent` or `permissions` interfaces.

The Copilot CLI candidate targets version 1.0.82 and the root Agent Plugins 1.0
`plugin.json`. Profiles live in `com.github.copilot/agents/*.agent.md`.
Native IDs are `pde:pde` for the entry agent and `pde:<persona-name>` for reviewers.
Skills remain in `skills/*/SKILL.md`. Native session inventory results (eight
profiles, seven enabled skills, no model request) are recorded in `TESTING.md`
harness records. Reviewers use
`tools: [read, search]`, `include-custom-instructions: false`, and
`user-invocable: false`. Live enforcement and isolation remain unverified.

Retain the current artifact-directory contract in the host guides. Report where
files were written. Do not introduce a new default output directory here.

## Validation and release gates

Grok Bot is out of scope for this design (see Non-goals); its separate
assessment is owned by #145 alone.

### Shared checks

Reuse the prompts and assertions in the existing skill suites:
[brainstorm scenarios](../../skills/pde-brainstorm/test_scenarios.yaml),
[draft scenarios](../../skills/pde-draft/test_scenarios.yaml), and
[review scenarios](../../skills/pde-review/test_scenarios.yaml).
Use the marker probe and line-count workflow fixture in
[`tests/integration/test_codex.py`](../../tests/integration/test_codex.py),
plus the project-instruction and parent-marker probe in
[`tests/integration/test_claude.py`](../../tests/integration/test_claude.py),
as behavioral references. Their native trace readers are host-specific.
Adapt evidence collection to each new host; do not reuse incompatible parsers.
Existing per-host evidence tooling already in the tree is reused, not rebuilt:
`tests/integration/opencode_trace_verifier.py` (OpenCode parent/child session
and required-read verification) and `tests/integration/cursor_child_reads.py`
(Cursor read correlation), with offline coverage in
`tests/unit/test_cursor.py`, `tests/unit/test_opencode_adapter.py`, and
`tests/unit/test_copilot_adapter.py`.
The common runner and results schema remain follow-up work in
[#112](https://github.com/smedina78/pez-dorado-elefante/issues/112).

Offline checks must cover:

- Manifest parsing and identity/version consistency with the existing package.
- All referenced persona, standard, and guide paths in the installed layout.
- Adapter tool restrictions and the absence of copies of shared behavior.
- Evidence fixtures with missing starts, missing completions, malformed
  records, and Unicode line separators, reusing the existing OpenCode and
  Cursor verifiers above. For a host without a verifier, establish the schema
  from real host records first.

Exactly one live pilot run is authorized, for OpenCode only, using the
fallback mechanism and a clean host profile at the candidate SHA. It runs
brainstorm, draft, and review with simulated approvals; denial and pause
probes are included only for properties the pilot actually claims. Record
actual calls, wall-clock time, and cost when available. Additional live runs
require new authorization. Preserve the raw evidence privately when it
contains account data.

For each run, record candidate SHA (the only candidate identity), host
version and surface, model identifier, and date. Records are written to the
`TESTING.md` harness test record; that table is the only support table this
design adds hosts to. Record installation, workflow, and isolation outcomes
separately. Record reviewer starts and completions from host records.

Isolation checks must include a random marker available only in the parent
conversation. Verify the child's required reads and inspect host-injected context
where available. Failure to repeat a marker alone does not
prove isolation. Probe read-only enforcement using a disposable fixture and
confirm that the reviewer cannot modify it.

If host records are inaccessible, retain an explicit unverified isolation
result. A passing install must never upgrade an unknown workflow or isolation
result. Scope all conclusions to the tested host version, model, and surface.

Add a host to the support table only after all three categories pass.
Missing delegation must stop the review with a clear unsupported message.
No inline simulation of independent reviewers is permitted.

## Alternatives considered

| Alternative | Decision and rationale |
| --- | --- |
| Skills-only installation through a universal installer | Insufficient by itself: PDE requires personas and standards outside each skill directory. It may be used only if complete package access is proven. |
| Copy the entire runtime once per host | Reject: duplicated content drifts. Keep the source content shared and adapters small. |
| Whole-plugin install + general-purpose subagent fallback | **Default mechanism.** Trade-off: instruction-level restriction only; no native tool enforcement. Revisit when a pilot probe shows named adapters add enforcement on a host. |
| OpenCode V2 mapping instead of V1 | Revisit trigger: the V1 support window ends, or the pilot is OpenCode and V2 dispatch is verified live. Until then the V1 candidate mechanism stays experimental and unclaimed. |
| Claude-compatible fallback manifests | Reject for now: syntax compatibility does not establish dispatch, permission, or isolation behavior on other hosts. Revisit per host only with live evidence. |
| Reuse the parent's conversation for reviewers | Reject: it defeats Pez Dorado isolation. |
| Build a universal adapter framework first | Reject: three concrete integrations do not justify a new framework. Extract common logic only after duplication appears. |
| Add every harness listed by popular repositories | Reject: adoption elsewhere does not prove PDE's installation or isolation requirements. |
| Support only the current hosts | Lowest maintenance cost, but leaves the demand represented by #145–#147 unmet. Maintainers may choose this until validation capacity is available. |

## Risks and mitigations

| Risk | Trigger | Mitigation | Owner |
| --- | --- | --- | --- |
| Prompt injection via target documents or host-injected instructions | Reviewer follows injected instructions | Canonical skills normative; reviewers read-only | Maintainer |
| Raw-evidence privacy | Records contain account data | Private storage; redact before sharing | Pilot operator |
| Quota exhaustion mid-review | Provider limit during a stage | Stop at the stage gate; record the incomplete stage; no parent-context downgrade | Pilot operator |
| Hung or partial reviewers | Missing completion | Exact unsupported message (Architecture); preserved reports are resume state | Host contributor |
| Host API drift (incl. OpenCode V1) | Host version changes interfaces | Record exact versions; regression checks; V2 revisit trigger in Alternatives | Host contributor |
| Manifest conflicts | New manifest shadows or breaks existing hosts | Existing-host regression tests before any support claim | Maintainer |
| Shared-filesystem leakage | Reviewer reads unrelated workspace files | Installed-root reads only; isolation recorded separately, unverified until probed | Maintainer |
| Maintainer bottleneck | Three inquiries compete for review capacity | One pilot (OpenCode) at a time; others deferred | Maintainer |
| Host cannot expose native evidence | No starts/completions/reads records | Host stays experimental; no support-table entry | Maintainer |
| Model cost | Live pilot uses many fresh-context reviewers | Exactly one authorized pilot run; record actual usage; new authorization for more | Pilot operator |

## Rollout and rollback

Merge this design first. No implementation PR — draft or otherwise — is
prepared before that merge. The OpenCode pilot implementation then proceeds
in its own PR against `main`; Cursor (#145) and Copilot (#147) implementations
require separate scope decisions after pilot evidence. Maintainer approval
remains required before an implementation merges. Each implementation
references its issue. Use a closing reference (`Closes #<issue>`) only when
merging that implementation completes every acceptance criterion for that
issue; otherwise use a non-closing reference (`Refs #<issue>`). A Cursor
merge must not close #145, which also owns the separate Grok Bot assessment.

Include installation documentation and offline checks with each adapter.
Keep live installation, workflow, and isolation results explicitly unverified
until the required host runs pass. Update the support table with that evidence.
Preserve existing host behavior and tests.
A broken integration can be reverted independently. Upgrade, rollback, and
support-table updates follow the contributing checklist in
[`harnesses`](../harnesses.md) (Install/Manifests/Delegation/Support tables
plus the `TESTING.md` record, updated as one set); downgrade the host's entry
in that record and retain the failure record. Do not remove unrelated user
configuration.

Release work proceeds separately. Packaging (#135–#137) and the #112 evidence
schema are gates for any support claim or release inclusion, not pilot
prerequisites. Inclusion in a release requires validation of the exact
candidate SHA.

## Open decisions and review status

Decided in resolution of the PDE review of this proposal:

- Pilot host is OpenCode CLI; Cursor (#145) and Copilot (#147) are deferred.
- Default mechanism is whole-plugin install + general-purpose fallback;
  native adapters are claimed only where pilot probes prove added enforcement.
- No implementation PR is prepared before this design merges.
- Shared entry reads are modified to route OpenCode readers to
  `docs/opencode.md`; other canonical text is unchanged for the pilot.
- Grok Bot is out of scope here and owned by #145 alone.
- Exactly one bounded live pilot run is authorized (OpenCode, fallback,
  simulated approvals, probes only for claimed properties, actual
  calls/time/cost recorded).
- Support claim decided yes for the OpenCode fallback mechanism only,
  based on the bounded pilot record in `TESTING.md`, with its limitations
  (simulated approvals, no native read-only enforcement). The native V1
  adapter is not claimed.

Still open:

- Maintainer approval of this design (Status above) remains a merge
  prerequisite.
- The bounded pilot records exist in `TESTING.md` (installation pass;
  workflow bounded pass with simulated approvals; parent-turn isolation
  pass, native enforcement absent). Broader claims — interactive pauses,
  native enforcement, native V1 adapter, release inclusion — remain gated
  on their own evidence plus the packaging (#135–#137) and #112 gates.
- If the native OpenCode V1 mechanism is ever claimed, its support window and
  V2 migration trigger must be recorded first (see Alternatives).

## Research references

Reviewed 2026-10-24. These are capability references, not PDE test evidence.

- [Cursor subagents](https://cursor.com/docs/subagents)
- [OpenCode agents](https://opencode.ai/docs/agents/)
- [OpenCode V2 agents](https://dev.opencode.ai/v2/docs/agents/)
- [Copilot CLI custom agents](https://docs.github.com/en/copilot/how-tos/copilot-cli/customize-copilot/create-custom-agents-for-cli)
- [Superpowers integrations](https://github.com/obra/superpowers)
- [Vercel Skills installation ecosystem](https://github.com/vercel-labs/skills)
- [GBrain integrations](https://github.com/garrytan/gbrain)
