# Monstly Skills (Official MCP Client Plugin)

6 lightweight workflow skills wired natively to the **[Monstly](https://monstly.com)** MCP server (`https://api.monstly.com/mcp`).

Instead of exporting Search Console CSVs or running manual prompts, these skills guide Claude Code, Cursor, Codex, Gemini CLI, and Antigravity to pull live data from your Monstly workspace, apply **Rank-Guard** safe edits, and log every shipped change for instant IndexNow pings and rolling Day 1 to 28 impact proof.

## Quick Start

### 1. Connect the Monstly MCP Server

**Claude Code:**
```bash
claude mcp add --transport http monstly https://api.monstly.com/mcp
```

**Cursor / Windsurf / Antigravity / Generic MCP:**
```json
{
  "mcpServers": {
    "monstly": {
      "type": "http",
      "url": "https://api.monstly.com/mcp"
    }
  }
}
```

### 2. Install the 6 Skills

**Claude Code Plugin Marketplace:**
```bash
/plugin marketplace add SaschaHeyer/monstly-skills
/plugin install monstly@monstly
```

**Gemini CLI Extension:**
```bash
gemini extensions install https://github.com/SaschaHeyer/monstly-skills
```

**Shell installer (Claude Code, Cursor, Codex, or project-local):**
```bash
git clone --depth 1 https://github.com/SaschaHeyer/monstly-skills.git
bash monstly-skills/install.sh          # ~/.claude/skills (default)
bash monstly-skills/install.sh --cursor # ~/.cursor/skills
bash monstly-skills/install.sh --codex  # ~/.codex/skills
bash monstly-skills/install.sh --agents # ~/.agents/skills
```

## Included Skills (6)

| Skill | What it does via Monstly MCP |
| --- | --- |
| `monstly-setup` | Onboards a site, confirms business facts, installs the cookieless AI beacon & IndexNow file, verifies live, and runs the baseline AI check |
| `monstly-weekly-fix` | Pulls your #1 priority fix (wrong fact, technical blocker, or striking-distance page), edits safely under Rank-Guard, and logs it |
| `monstly-ai-visibility` | Audits ChatGPT, Gemini, Google AI Mode, and AI Overviews citations and fixes wrong-fact alerts |
| `monstly-technical-audit` | Runs the live 100-page Technical SEO Site Crawl, AI crawler `robots.txt` audit, and XML image sitemap check |
| `monstly-competitor-gaps` | Executes `IMPROVE` vs. `NEW` competitor sitemap & keyword gaps with GSC cannibalization protection |
| `monstly-record-change` | Logs a shipped change for live verification, IndexNow ping, Rollback Watch, and rolling Day 1 to 28 click & AI-visit proof |

## Links

- **Website & 7-day free trial:** https://monstly.com
- **MCP Setup Guide:** https://monstly.com/mcp
- **Auto Modes (GitHub PRs & WordPress):** https://monstly.com/autopilot
- **Live AI Citation Benchmark Data:** https://monstly.com/data
