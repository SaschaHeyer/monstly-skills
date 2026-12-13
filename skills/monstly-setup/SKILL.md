---
name: monstly-setup
description: "Onboard a website in Monstly over MCP: check setup status, confirm business facts, install the cookieless AI visitor beacon and IndexNow key file, verify live, and trigger the baseline AI visibility check."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly Site Onboarding

Use this skill when connecting a new website to Monstly or finishing the 5 core onboarding steps (`Search Console`, `business facts`, `tracking snippet`, `IndexNow .txt file`, and `baseline AI check`).

## Prerequisite

Ensure the **Monstly MCP server** (`https://api.monstly.com/mcp`) is connected. If not connected yet, guide the user to add it or sign in at `https://monstly.com/app`.

## Workflow

1. **Discover sites and current status:**
   - Call `sites_list()` to find the target site (or call `site_add(domain=...)` if not added yet).
   - Call `setup_status(site=..., verify_live=true)` and `profile_get(site=...)`.
2. **Confirm business facts (required for accurate wrong-fact alerts):**
   - If the profile is `draft` or empty, call `profile_draft(site=...)` to extract facts from the live site.
   - Present a compact summary table (offer, pricing, trial, audience, primary CTA) and ask at most 3 short confirmation questions before saving with `profile_update(site=..., status="confirmed", ...)`.
3. **Install tracking snippet & IndexNow file (if codebase is open):**
   - Pull exact snippets from `setup_status` / `setup_kit`.
   - Add the cookieless `<script src="https://api.monstly.com/b.js" data-site="..." defer></script>` to the site's root layout `<head>`.
   - Create `public/<indexnow_key>.txt` containing only `<indexnow_key>`.
   - After deployment, call `setup_verify(site=...)` to verify both live.
4. **Google Search Console:**
   - If `gsc_connected` is false, give the user the direct portal link `https://monstly.com/app/<domain>/setup` to approve Search Console read-only OAuth.
5. **Run baseline AI check:**
   - Once facts are confirmed and `last_ai_check_at` is null, call `check_now(site=...)` to establish the 4-engine baseline (ChatGPT, Gemini, AI Mode, AI Overviews).

## Rules

- Never guess unconfirmed prices or trial terms.
- Skip empty metric tools until at least GSC or the baseline AI check has completed.
