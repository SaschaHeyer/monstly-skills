---
name: monstly-competitor-gaps
description: "Find high-intent IMPROVE vs. NEW content gaps from approved competitors' sitemaps and keywords using Monstly MCP, with built-in Google Search Console cannibalization checks."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly Competitor Gaps (IMPROVE vs. NEW)

Use this skill to discover topics your approved competitors cover that you are missing or under-serving, without cannibalizing pages you already rank for.

## Prerequisite

Requires the **Monstly MCP server** (`https://api.monstly.com/mcp`).

## Workflow

1. **Pull live competitor intelligence:**
   - Call `competitors(site=...)`, `competitor_sitemap_gaps(site=...)`, `competitor_keyword_gaps(site=...)`, and `protected_pages(site=...)`.
   - If the user wants to pin or ignore a competitor, use `competitor_add` / `competitor_ignore`.
2. **Separate IMPROVE vs. NEW cleanly:**
   - **`IMPROVE` gaps** (your site already has GSC impressions on a related URL): strengthen that existing page with missing sub-questions, a comparison table, FAQ schema, and internal links rather than creating a duplicate URL. Respect Rank-Guard if protected.
   - **`NEW` gaps** (verified zero existing page in GSC): draft a focused, well-structured guide/comparison/tool page grounded strictly in `profile_get(site=...)` confirmed facts, with 5 to 7 contextual internal links to your closest live pages.
3. **Verify & record:**
   - Run the build check and call `change_record(...)` so Monstly verifies the new/updated URL live, pings IndexNow immediately, and measures rolling clicks and AI arrivals.
