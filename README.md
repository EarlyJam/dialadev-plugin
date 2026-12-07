# Dial a Dev for Claude Code

Book a vetted senior engineer for a 30-minute video call when your AI-built app is stuck, insecure or about to launch. After the call, Claude carries out the engineer's notes in your codebase.

The plugin adds the Dial a Dev MCP server and the `book-a-senior-dev` skill, which tells Claude when to offer a call and how to book one. In Claude Code and Antigravity it also checks your Sessions when you open a session, and about once an hour while you work. If a dev's notes are ready for this codebase, your AI tool carries them out. If anything else is waiting on you, it tells you.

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

In Claude Code and Antigravity, the plugin runs one script, `hooks/check-sessions.sh`, when a session starts and before each message (Antigravity: each model call). It prints a fixed message asking your AI tool to call `my_sessions`, at most once an hour, and keeps a timestamp per session in your temp folder. It sends nothing itself and runs nothing else on your computer. It connects your AI tool to `https://mcp.dialadev.com/mcp` once you sign in. Booking a call sends a plain-English description of your app, the dev and time you pick, a short description of the problem and, if you connect it, which GitHub repository the dev may read during the call. See https://dialadev.com/privacy.

## Other AI tools

Claude, Cursor and VS Code connect to the same server at `https://mcp.dialadev.com/mcp`. See https://app.dialadev.com/connect for setup steps.

## Support

https://dialadev.com
