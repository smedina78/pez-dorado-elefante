# Changelog - Pez Dorado Elefante (PDE)

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.0] - 2024-11-14

### Added
- Initial release of Pez Dorado Elefante (PDE)
- Plugin Development Environment for AI agents
- 9 specialized agents for Claude Code:
  - bootstrap_orchestrator
  - codebase_details
  - comprehension
  - design_critic
  - implementation_readiness
  - structural
  - style
  - synthesizer
  - zoom_out
- Cursor plugin with codebase_details agent
- Plugin manifest with OpenAI extension support
- AgentDB + HNSW vector search integration
- Dual-mode collaboration (Claude Code + Codex)

### Changed
- Migrated to pnpm 10.x configuration
- Updated package.json with proper pnpm 10.x fields

### Security
- Input validation at system boundaries
- Encrypted storage for sensitive data
- Path traversal prevention

## [0.0.5] - 2024-11-10

### Added
- Initial plugin structure
- Basic agent definitions
- Plugin manifest configuration
- GitHub workflows for CI/CD

## [0.0.1] - 2024-11-05

### Added
- Initial project structure
- Plugin architecture foundation