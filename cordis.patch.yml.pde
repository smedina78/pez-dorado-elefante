# --- PDE (Pez Dorado Elefante) integration ---
# PDE is a local clone of elephant-goldfish-model. Its "goldfish" reviewers
# need fresh-context subagents with a local model. We:
#   1. declare an agent preset that pins the child to the local Ollama route
#      (<local-model>) so reviewers never fall back to a paid/remote model;
#   2. override the base bundle's tool-subagent row to advertise that preset
#      and enable model selection/discovery.
#
# The local route is the FreeLLMAPI gateway (), which proxies to Ollama
# () where <local-model> lives. Auth is the unified key from local env file.

- id: agent-preset-registry
  name: "@deepseek-ai/dsh-agent-preset-registry"
  config:
    default: standard
    selectedDefault: !!js (ctx) => ctx.get('settings').selected ?? 'standard'

- insert:
    - id: preset-pde-goldfish-ollama
      name: "@deepseek-ai/dsh-agent-preset"
      config:
        id: pde-goldfish-ollama
        name: PDE Goldfish (Ollama local)
        description: >-
          PDE "pez dorado" reviewer: a fresh-context subagent that audits a
          design document without the parent conversation. Pinned to the local
          Ollama route (<local-model>) so reviews stay on-device.
        order: 10
        plugins:
          - id: persona
            name: "@deepseek-ai/dsh-persona"
            config:
              prefix: |
                You are a PDE (Pez Dorado Elefante) "pez dorado" reviewer.
                You run in a FRESH context: you see only the document and its
                referenced source material, never the earlier conversation.
                Your job is to find unstated assumptions, unclear requirements
                and implementation risks. Be skeptical, concrete, and brief.
                Never narrate tool usage. Write your report to the file path
                you are given; do not paste large content into chat.
          - id: agent-instructions
            name: "@deepseek-ai/dsh-agent-instructions"
            config:
              maxBytes: 65536
          - id: tool-fs
            name: "@deepseek-ai/dsh-tool-fs"
          - id: tool-fs-search
            name: "@deepseek-ai/dsh-tool-fs-search"
          - id: tool-web
            name: "@deepseek-ai/dsh-tool-web"
            config:
              fetch: true
          - id: tool-goal
            name: "@deepseek-ai/dsh-tool-goal"
          - id: tool-todo
            name: "@deepseek-ai/dsh-tool-todo"
            config:
              allowParallelInProgress: true

# Override the base bundle's tool-subagent row: keep provider=spawn
# (fresh context, no parent history) but pin the child model to the local
# Ollama route and advertise the PDE goldfish preset.
- id: tool-subagent
  name: "@deepseek-ai/dsh-tool-subagent"
  config:
    provider: spawn
    toolName: subagent
    modelSelection: true
    modelDiscovery: true
    agentPreset: pde-goldfish-ollama
    allowedAgentPresets:
      - pde-goldfish-ollama
      - standard
    agentOptions:
      provider: freellmapi
      model: <local-model>
      reasoningEffort: low
      maxTokens: 4096
    maxDepth: 1
