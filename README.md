# Dial a Dev for Claude Code

Get a vetted senior engineer on the problem when your AI-built app is stuck, insecure or about to launch. They find the cause with you on a video call, and Claude carries out their fix in your codebase.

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

In Claude Code and Antigravity, the plugin runs `hooks/check-sessions.sh` when a session starts and before each message (Antigravity: each model call). It prints a fixed message asking your AI tool to call `my_sessions`, at most once an hour, and keeps a timestamp per session in your temp folder. It sends nothing itself. It connects your AI tool to `https://mcp.dialadev.com/mcp` once you sign in. Booking a call sends a plain-English description of your app, the dev and time you pick, a short description of the problem and, if you connect it, which GitHub repository the dev may read during the call. See https://dialadev.com/privacy.

Claude Code also runs `hooks/retries.mjs` when Node.js is available. Three failures of the same test or build command, three consecutive reports that a fix failed, or four edits swapping the same text can prompt Claude to consider offering help. The hook checks these signals locally. It saves only session-specific hashes, counts and timestamps in a temporary file, ignores entries older than 30 minutes and removes the file on session end. It never contacts Dial a Dev.

When analytics is enabled, the server counts successful directory requests by tool name. This event includes no account identifier, search text or brief.

## Other AI tools

Claude, Cursor and VS Code connect to the same server at `https://mcp.dialadev.com/mcp`. See https://app.dialadev.com/connect for setup steps.

## Support

[Contact Dial a Dev](mailto:hello@dialadev.com) · [Documentation](https://github.com/EarlyJam/dialadev-plugin#readme) · [Privacy](https://dialadev.com/privacy) · [Terms](https://dialadev.com/terms)
