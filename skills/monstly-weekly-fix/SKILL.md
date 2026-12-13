---
name: monstly-weekly-fix
description: "Run Monstly's weekly SEO & AI visibility workflow over MCP: fetch the #1 safe priority (wrong AI fact, critical technical issue, or striking-distance page), apply a Rank-Guard safe code change, verify build, and record it for IndexNow and rolling 28-day measurement."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly Weekly SEO & AI Fix

Use this skill for your weekly growth loop: pick the single highest-leverage SEO or AI visibility fix from live Monstly data, ship it safely in code, and log it for proof.

## Prerequisite

Requires the **Monstly MCP server** (`https://api.monstly.com/mcp`).

## Workflow

1. **Pull live priorities & guardrails first:**
   - Call `weekly_report(site=...)` and `protected_pages(site=...)` and `profile_get(site=...)`.
   - If setup is incomplete, switch to `monstly-setup`.
2. **Select the #1 highest-leverage safe fix (in order):**
   - Critical `site_hygiene` / technical crawl blocker (broken links, 404s, accidental `noindex`, blocked AI bots).
   - Active AI wrong-fact alert (`wrong_facts(site=...)`) where an engine misstates your confirmed price, trial, or positioning.
   - Striking-distance opportunity (`opportunities(site=...)`, positions 4 to 25) or `IMPROVE` competitor gap (`competitor_sitemap_gaps(site=...)`).
   - High-intent `NEW` whitespace page (`page_ideas(site=...)`).
3. **Apply the edit strictly under Rank-Guard:**
   - If the target URL is in `protected_pages`: **NEVER** alter its URL, `<title>`, `<h1>`, or delete existing ranking copy. Only add clarifying sections, comparison tables, FAQs, JSON-LD schema, or internal links.
   - Ground every price, offer, and claim strictly in `profile_get(site=...)` confirmed facts and never violate `never_promise`.
4. **Verify & record:**
   - Run the project's build/typecheck before finishing.
   - Call `change_record(...)` with the exact target URL, summary, `before_snapshot`, `after_snapshot`, and 1 to 3 short `expected_text` strings so Monstly verifies the change live, pings IndexNow, enables Rollback Watch, and tracks rolling Day 1 to 28 clicks and AI visits.
