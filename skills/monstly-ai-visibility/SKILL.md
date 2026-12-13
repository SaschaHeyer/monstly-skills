---
name: monstly-ai-visibility
description: "Audit how ChatGPT, Gemini, Google AI Mode, and AI Overviews mention and cite your brand via Monstly MCP, diagnose wrong-fact alerts against your confirmed business profile, and ship verified on-page fixes."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly AI Visibility & Wrong-Fact Defense

Use this skill when checking how AI answer engines talk about your brand, diagnosing why competitors are cited instead of you, or fixing wrong facts.

## Prerequisite

Requires the **Monstly MCP server** (`https://api.monstly.com/mcp`).

## Workflow

1. **Pull live AI telemetry:**
   - Call `ai_visibility(site=...)`, `wrong_facts(site=...)`, and `profile_get(site=...)`.
2. **Present a concise scorecard:**
   - Mention share and citation count per engine (ChatGPT, Gemini, Google AI Mode, AI Overviews).
   - List open wrong-fact alerts side by side: `Engine | Question | What AI Claimed | Confirmed Truth`.
   - List the top missed buyer questions where competitors appear and your brand does not.
3. **Fix wrong facts first:**
   - Call `protected_pages(site=...)` before editing any live page.
   - Add clear, plain-text, quotable facts (pricing, free trial, positioning, FAQ Q&A, matching JSON-LD schema) on the relevant product/pricing page without breaking Rank-Guard locks.
4. **Close the loop:**
   - Call `change_record(...)` with `expected_text` phrases confirming the updated facts so Monstly verifies them live, pings IndexNow, and re-checks on the next AI run.
