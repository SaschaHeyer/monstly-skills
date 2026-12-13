---
name: monstly-record-change
description: "Record a shipped SEO or AI visibility page update in Monstly over MCP so Monstly verifies it live, pings IndexNow, watches for rank drops, and measures rolling Day 1 to 28 Google clicks, position, and AI visitor arrivals."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly Record Change & Measure Impact

Use this skill immediately after shipping any SEO, technical, or AI visibility edit to close the feedback loop in Monstly's Change Ledger.

## Prerequisite

Requires the **Monstly MCP server** (`https://api.monstly.com/mcp`).

## Workflow

1. **Record the change:**
   - Call `change_record(...)` with:
     - `site`: domain or site ID
     - `url`: exact canonical live URL updated
     - `change_type`: `add_section`, `faq`, `schema`, `fix_wrong_fact`, `technical_hygiene`, or `new_page`
     - `summary`: concise plain-English summary of what changed and why
     - `before_snapshot` & `after_snapshot`: short before/after descriptions
     - `expected_text`: 1 to 3 exact short phrases present on the updated live page for automatic verification
     - `query` (optional): primary target query if applicable
2. **Review active outcomes:**
   - Call `page_changes(site=...)` to inspect live verification status, IndexNow ping status, Rollback Watch alerts, and rolling Day 1 to 28 Google click pace, position deltas, and cookieless AI visits per updated page.
