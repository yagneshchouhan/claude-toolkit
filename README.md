# claude-toolkit

A personal Claude Code plugin marketplace. One `marketplace add` gives access to five community plugins, each fetched from its original source (nothing is copied into this repo).

| Plugin | What it does | Source | License |
| --- | --- | --- | --- |
| `ponytail` | Pushes Claude toward the simplest code that works | [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail) | MIT |
| `egm` | Google's Elephant-Goldfish Model: design with context, review with fresh eyes | [google/elephant-goldfish-model](https://github.com/google/elephant-goldfish-model) | Apache-2.0 |
| `agent-reach` | Read-only research on YouTube, Reddit, GitHub, X, podcasts, web pages | [Panniantong/Agent-Reach](https://github.com/Panniantong/Agent-Reach) | MIT |
| `rea` | Reverse Engineer Anything: apps, packages, native binaries | npm [`rea-agents`](https://www.npmjs.com/package/rea-agents) ([repo](https://github.com/morluto/rea)) | MIT |
| `ui-ux-pro-max` | UI/UX design intelligence: styles, palettes, fonts, stack guidelines | [nextlevelbuilder/ui-ux-pro-max-skill](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill) | MIT |

## Install

Requires [Claude Code](https://code.claude.com/docs/en/overview) plus `git` and `npm` on your PATH.

### Everything at once

macOS / Linux / WSL:

```bash
./install.sh
```

Windows PowerShell:

```powershell
.\install.ps1
```

### Or pick what you want

In a terminal:

```bash
claude plugin marketplace add yagneshchouhan/claude-toolkit
claude plugin install ponytail@yagnesh-toolkit
claude plugin install egm@yagnesh-toolkit
claude plugin install agent-reach@yagnesh-toolkit
claude plugin install rea@yagnesh-toolkit
claude plugin install ui-ux-pro-max@yagnesh-toolkit
```

Inside a Claude Code session, the same thing is `/plugin marketplace add yagneshchouhan/claude-toolkit`, then `/plugin` to browse and install.

Start a new Claude Code session afterwards so the plugins load.

While this repo is private, the machine you install from needs git access to it (for example `gh auth login`).

## Using them

| Plugin | How to use |
| --- | --- |
| `ponytail` | `/ponytail lite`, `/ponytail full`, `/ponytail ultra`, `/ponytail off`; `/ponytail-review` checks the current diff |
| `egm` | Commands are prefixed `/egm:`, for example `/egm:egm-brainstorm` |
| `agent-reach` | Ask Claude to read a YouTube, Reddit, GitHub or X link. See the note below |
| `rea` | Ask Claude to analyze a binary, package or app by path |
| `ui-ux-pro-max` | Ask for UI work in plain words ("build a landing page", "design a dashboard") |

## Notes

- **Don't install twice.** If you already installed one of these from its own marketplace (for example `ponytail@ponytail`) or ran `npx rea-agents setup`, remove that copy first, or you get duplicate skills and MCP servers.
- **agent-reach** installs the skill only. The `agent-reach` command-line tool it drives is a separate install: follow [its install guide](https://github.com/Panniantong/Agent-Reach/blob/main/docs/install.md), and review each step it proposes.
- **rea** needs Node.js. Native binary analysis also needs an existing Ghidra, IDA, Hopper or Kuna install; JavaScript and Electron analysis works without one.
- **ponytail** has optional settings (task board, webhook). Run `/plugin configure ponytail@yagnesh-toolkit` to set them; the webhook is off by default.
- **Versions track upstream.** Each plugin follows its source's default branch (or npm `latest`). To freeze one, add a `"sha"` (GitHub) or `"version"` (npm) to its `source` in `.claude-plugin/marketplace.json`.
- These are third-party plugins. Several run hooks or local tools, so skim the upstream repo before installing on a work machine.

## Update or remove

```bash
claude plugin marketplace update yagnesh-toolkit   # refresh the catalog
claude plugin update ponytail@yagnesh-toolkit      # update one plugin
claude plugin marketplace remove yagnesh-toolkit   # remove the marketplace and its plugins
```

## Adding another plugin

Add an entry to `plugins` in `.claude-plugin/marketplace.json`, run `claude plugin validate .`, and push.
