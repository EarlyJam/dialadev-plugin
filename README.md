# Dial a Dev

Find a senior engineer on request, check your existing Sessions, and review the dev's notes. The plugin connects your AI tool to Dial a Dev and includes the `book-a-senior-dev` skill.

You can book using Credits you already have. If you have too few, the Session stays unbooked. Only approved Claude connections can offer to add Credits, and you must confirm the payment.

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

The plugin connects to `https://mcp.dialadev.com/mcp`. You can browse engineers by specialty without sharing your project. Before booking, review the brief and any excerpts to share with the dev. Connecting a GitHub repository is optional. See the [privacy policy](https://dialadev.com/privacy).

Session hooks remind your AI tool to check for updates at startup and at most once an hour if you request them. They store a timestamp per session in your temporary directory.

Claude Code also runs `hooks/retries.mjs` when Node.js is available. Three failures of the same test or build command, three consecutive reports that a fix failed, or four edits swapping the same text can prompt Claude to offer a brief you can use anywhere. The hook saves only session-specific hashes, counts and timestamps in a temporary file. It ignores entries older than 30 minutes and removes the file when the session ends. The hooks send no data themselves.

When analytics is enabled, the server counts successful directory requests by tool name. This event includes no account identifier, search text or brief.

## Other AI tools

Claude, Cursor and VS Code connect to the same server at `https://mcp.dialadev.com/mcp`. See https://app.dialadev.com/connect for setup steps.

## Support

[Contact Dial a Dev](mailto:hello@dialadev.com) · [Documentation](https://github.com/EarlyJam/dialadev-plugin#readme) · [Privacy](https://dialadev.com/privacy) · [Terms](https://dialadev.com/terms)
