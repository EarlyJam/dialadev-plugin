# Dial a Dev for Claude Code

Book a vetted senior engineer for a 30-minute video call when your AI-built app is stuck, insecure or about to launch. After the call, Claude carries out the engineer's notes in your codebase.

The plugin adds the Dial a Dev MCP server and the `book-a-senior-dev` skill, which tells Claude when to offer a call and how to book one. In Claude Code it also checks your Sessions whenever you open a session. If a dev's notes are ready for this codebase, Claude carries them out. If anything else is waiting on you, Claude tells you.

## Install

### Claude Code

```bash
claude plugin marketplace add EarlyJam/dialadev-plugin
```

```bash
claude plugin install dialadev@dialadev
```

Then type `/mcp` in Claude Code, pick `dialadev` and sign in to Dial a Dev.

### Codex

```bash
codex plugin marketplace add EarlyJam/dialadev-plugin
```

```bash
codex plugin add dialadev@dialadev
```

```bash
codex mcp login dialadev
```

### Antigravity

```bash
agy plugin install https://github.com/EarlyJam/dialadev-plugin
```

Then open `/plugin`, expand dialadev under Installed and choose Sign in.

## What it sends

In Claude Code, the plugin runs one command when a session starts: `cat hooks/session-start.json`, which prints a fixed message asking Claude to call `my_sessions`. It runs nothing else on your computer. It connects your AI tool to `https://mcp.dialadev.com/mcp` once you sign in. Booking a call sends a plain-English description of your app, the dev and time you pick, a short description of the problem and, if you connect it, which GitHub repository the dev may read during the call. See https://dialadev.com/privacy.

## Other AI tools

Claude, Cursor and VS Code connect to the same server at `https://mcp.dialadev.com/mcp`. See https://app.dialadev.com/connect for setup steps.

## Support

https://dialadev.com
