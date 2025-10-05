# Tauri + React + TypeScript + NixOS

This project uses Tauri, React, and TypeScript with a reproducible NixOS development environment.

## Prerequisites

- NixOS with flakes enabled
- direnv and nix-direnv installed

## Getting Started

1. **Enter the project directory:**
   ```bash
   cd tauri-app
   ```

2. **Allow direnv to load the environment (first time only):**
   ```bash
   direnv allow
   ```
   The Nix environment will automatically load with all required dependencies.

3. **Install dependencies:**
   ```bash
   pnpm install
   ```

4. **Run the development server:**
   ```bash
   pnpm tauri dev
   ```

## Project Structure

- `src/` - React frontend source code
- `src-tauri/` - Tauri (Rust) backend code
- `flake.nix` - NixOS development environment configuration
- `.envrc` - direnv configuration

## Development Environment

The `flake.nix` provides:
- Rust 1.90.0 with cargo-tauri
- Node.js 20 and pnpm
- All required system dependencies (WebKitGTK, GTK3, etc.)
- Development tools (rust-analyzer, pkg-config, etc.)

## Recommended IDE Setup

- [VS Code](https://code.visualstudio.com/) + [Tauri](https://marketplace.visualstudio.com/items?itemName=tauri-apps.tauri-vscode) + [rust-analyzer](https://marketplace.visualstudio.com/items?itemName=rust-lang.rust-analyzer)
