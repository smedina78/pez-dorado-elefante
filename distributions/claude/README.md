<p align="center">
  <a href="https://pde.local"><img src="docs/assets/readme-header.svg" width="480" height="116" alt="Pez Dorado Elefante"></a>
</p>

<p align="center">Diseña con un elefante. Revisa con un pez dorado.</p>

<p align="center">
  <a href="#install">Install</a> &ensp;·&ensp;
  <a href="#try-your-first-design">Quickstart</a> &ensp;·&ensp;
  <a href="docs/getting_started.md">Documentation</a> &ensp;·&ensp;
  <a href="https://pde.local">Website</a>
</p>

<br>

PDE is a local, self-contained open-source plugin that you run, to draft specs with deep-context agents and stress-test them with zero-context subagents before writing code.

**Elefante** holds your project context and drafts the specification. **Pez Dorado** reviewers examine the draft and referenced source material without the earlier conversation, helping expose unstated assumptions and blind spots. **You** make the architectural trade-offs and approve the specification before implementing.

Use it when a feature needs design decisions before implementation. For a small, clear bug fix, use your normal coding workflow.

## Install

Choose your coding agent. Install the complete plugin so its skills can read the reviewer prompts and document standards.

### Antigravity CLI

```sh
agy plugin install https://github.com/smedina78/pez-dorado-elefante
```

For the **Antigravity App** and **Antigravity for IDEs** (Visual Studio Code extension), run `/plugin` or see the [installation instructions](docs/harnesses.md#antigravity-app-and-antigravity-for-ides).

### Claude Code

```sh
claude plugin marketplace add smedina78/pez-dorado-elefante
claude plugin install pde@pde
```

### Codex

```sh
codex plugin marketplace add smedina78/pez-dorado-elefante
codex plugin add pde@pde
```

Start a new session after installation. For **Claude Cowork** and **ChatGPT Work**, see the [setup guide](docs/harnesses.md).

## Try your first design

Open your project in your coding agent and choose a feature that needs design decisions. This example adds webhook delivery: what should happen when a delivery fails, or the same event arrives twice?

The commands below are shown without a prefix. In Antigravity (agy CLI) and Claude Code, add the `/pde:` prefix, for example `/pde:pde-brainstorm`. On agy CLI 1.4.10 an unprefixed name is completed to the prefixed command ([#220](https://github.com/smedina78/pez-dorado-elefante/issues/220)), but 1.4.8 does not ([#196](https://github.com/smedina78/pez-dorado-elefante/issues/196)), so keep the prefix. In Codex, select the corresponding PDE skill from the skill picker. Brainstorming and review require a session that can create fresh subagents.

<img src="skills/pde-brainstorm/assets/icon.svg" width="20" height="20" align="top" alt=""> **Explore the idea**

```text
/pde-brainstorm Add webhook delivery to this project.
```

Discuss requirements and trade-offs with the agent. Fresh reviewers challenge the proposal, and the agent saves the agreed direction in `concepts_brief.md`.

<img src="skills/pde-draft/assets/icon.svg" width="20" height="20" align="top" alt=""> **Draft the specification**

```text
/pde-draft
```

The agent turns the brief into `design_draft.md`, pausing after each section for your feedback in chat.

<img src="skills/pde-review/assets/icon.svg" width="20" height="20" align="top" alt=""> **Review the draft**

```text
/pde-review design_draft.md
```

Use the draft path returned by the agent.

Fresh reviewers check the design, its clarity, its fit with the code, and its implementation plan. Choose which findings to address. When you approve the design, ask your coding agent to implement it.

See the [workflow guide](docs/getting_started.md) for the full process, including saving approved specifications under `docs/designs/`.

## How it works

<table>
  <thead><tr><th align="left">Role</th><th align="left">Context</th><th align="left">Responsibility</th></tr></thead>
  <tbody>
    <tr valign="top"><td><strong>Elefante</strong></td><td>Your project, requirements, and earlier decisions</td><td>Explore the problem and draft the specification.</td></tr>
    <tr valign="top"><td><strong>Pez Dorado</strong></td><td>The document and its referenced source material, without the earlier conversation</td><td>Find missing assumptions, unclear requirements, and implementation risks.</td></tr>
    <tr valign="top"><td><strong>You</strong></td><td>The goals and constraints that matter</td><td>Resolve trade-offs, approve the design, and decide what to build.</td></tr>
  </tbody>
</table>

Pez Dorado reviews require fresh subagent contexts. If your agent cannot create them, PDE stops the review. A review does not replace tests or human judgment. See [supported environments and verification limits](docs/harnesses.md#support-status--contributing-other-harnesses).

## Choose a skill

You can use each skill when you need it. You do not have to follow the full sequence.

<table>
  <thead><tr><th align="left">Skill</th><th align="left">Use it to…</th></tr></thead>
  <tbody>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-brainstorm/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-brainstorm/SKILL.md">Brainstorm</a></td><td>Test an idea and write a concept brief.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-draft/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-draft/SKILL.md">Draft</a></td><td>Turn a brief or existing notes into a design document.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-resolve/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-resolve/SKILL.md">Resolve</a></td><td>Work through review findings and agree on changes.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-bootstrap/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-bootstrap/SKILL.md">Bootstrap</a></td><td>Create or update documentation for an existing codebase.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-review/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-review/SKILL.md">Review</a></td><td>Review a design with fresh agents across five stages.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-review-loop/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-review-loop/SKILL.md">Review&nbsp;loop</a></td><td>Run a configured group of reviewers for a specific review task.</td></tr>
    <tr valign="top"><td width="160" valign="top"><img src="skills/pde-drift-report/assets/icon.svg" width="20" height="20" alt="" align="top">&nbsp;<a href="skills/pde-drift-report/SKILL.md">Drift&nbsp;report</a></td><td>Compare checked-in documents with the current source code.</td></tr>
  </tbody>
</table>

## Learn more

- [Getting started](docs/getting_started.md): the workflow and project layout.
- [Setup](docs/harnesses.md): installation, agent capabilities, and known limits.
- [Architecture](https://github.com/smedina78/pez-dorado-elefante/blob/main/docs/designs/architecture.md): how skills and reviewers fit together.
- [Testing](https://github.com/smedina78/pez-dorado-elefante/blob/main/TESTING.md): checks, execution records, and verification limits.
- [Dave Rensin’s original essay](https://medium.com/@drensin/elephants-goldfish-and-the-new-golden-age-of-software-engineering-c33641a48874): the ideas behind PDE.

## Contribute

See the [accessibility statement](https://github.com/smedina78/pez-dorado-elefante/blob/main/ACCESSIBILITY.md)
for accessibility goals, known limits, and how to report barriers.

Read [contributing](https://github.com/smedina78/pez-dorado-elefante/blob/main/CONTRIBUTING.md) for PRs, [issues](https://github.com/smedina78/pez-dorado-elefante/issues) for bugs, and [discussions](https://github.com/smedina78/pez-dorado-elefante/discussions) for questions.

## License

[Apache 2.0](LICENSE). This is a local fork, not an official upstream release.
