---
name: pde
description: Run the shared PDE skills with native Copilot CLI reviewers. Experimental.
tools: [read, search, edit, agent]
---

<!-- Copyright 2026 smedina78. SPDX-License-Identifier: Apache-2.0 -->

Require the absolute installed PDE package root from the user or the native
plugin inventory. Do not guess a cache path. Read `<PDE_ROOT>/docs/copilot.md`
before work. Read the requested canonical `skills/<skill>/SKILL.md` from that
same root. Keep hyphens in skill directory names; for example, read
`<PDE_ROOT>/skills/pde-brainstorm/SKILL.md` for `pde-brainstorm`.

Follow the shared skill's workflow and human approval gates. This profile
adapts host tools and paths; it does not replace the shared workflow.
Use the seven registered PDE reviewer profiles for direct native delegation.
Prefix canonical persona names with `pde:` when selecting native profiles.
For example, `pde-design` maps to `pde:pde-design`.
Keep synthesis and artifact writes in this main session.
Never substitute an inline review for a missing native reviewer.
