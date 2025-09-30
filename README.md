# Fishy

**Performance-First Neovim Configuration**

A minimal, blazing-fast Neovim configuration optimized for TypeScript/NestJS development with built-in performance profiling.

## Goals

- Eliminate Neovim performance lag on large TypeScript/NestJS codebases
- Achieve <100ms startup time (significantly faster than LazyVim)
- Create a minimal configuration with 5-7 essential plugins
- Implement built-in performance profiling as a first-class feature
- Demonstrate systems optimization skills for backend/systems programming
- Build a maintainable, modular Lua codebase

## Features

- ⚡ **Performance First**: Aggressive lazy-loading and optimization strategies
- 📊 **Built-in Profiling**: Startup time displayed on every launch
- 🎨 **Tokyonight Theme**: Clean, minimal aesthetic
- 🔧 **TypeScript/NestJS Optimized**: LSP and tooling tailored for web development
- 🖥️ **Cross-Platform**: Works identically on macOS and Arch Linux
- 📦 **Modular Design**: Easy to understand, customize, and extend

## Status

🚧 **Under Development**

Currently implementing Epic 1: Foundation & Performance Infrastructure

## Requirements

- Neovim ≥ 0.9.0
- Git
- Node.js and npm (for LSP servers)
- (Optional) Nerd Font for icons

## Installation

Installation scripts and detailed setup instructions coming soon.

## Documentation

- [Product Requirements Document](../docs/prd.md)
- [Architecture Document](../docs/architecture.md)
- [Brainstorming Session](../docs/brainstorming-session-results.md)

## License

MIT License (to be added)

## Project Structure

```
config/
├── init.lua           # Entry point
├── lua/
│   ├── config/        # Core configuration
│   ├── plugins/       # Plugin specifications
│   └── utils/         # Utility functions
├── benchmarks/        # Performance testing scripts
└── README.md          # This file
```

---

**Note**: This is a portfolio project demonstrating performance optimization and systems programming skills.# eel
