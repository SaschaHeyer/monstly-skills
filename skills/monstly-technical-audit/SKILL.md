---
name: monstly-technical-audit
description: "Run Monstly's live 100-page Technical SEO Site Crawl, AI crawler robots.txt audit, XML image sitemap check, and Google/Brave/Bing index inspection over MCP, then fix broken links, bad redirects, accidental noindex, and missing tags."
metadata:
  homepage: https://monstly.com/mcp
---

# Monstly Technical SEO & AI Crawler Audit

Use this skill to audit and repair site-wide technical blockers across Googlebot and AI crawlers (`GPTBot`, `OAI-SearchBot`, `ClaudeBot`, `PerplexityBot`, `Bravebot`, `Google-Extended`).

## Prerequisite

Requires the **Monstly MCP server** (`https://api.monstly.com/mcp`).

## Workflow

1. **Run fresh live audits:**
   - Call `site_hygiene(site=..., refresh=true)` to inspect `/robots.txt`, `/sitemap.xml` (`xmlns:image` + content-based `lastmod`), and run the live 100-page Technical SEO Site Crawl.
   - Call `index_status(site=...)` and `indexnow_status(site=...)` to inspect coverage gaps.
2. **Triage issues by severity:**
   - **Critical first:** Broken pages (`4xx`/`5xx`), broken internal links (`source_url -> target_url`), redirect loops, accidental `noindex` on public/sitemap pages, or blocked AI crawlers in `robots.txt`.
   - **Warnings next:** Redirect chains or temporary `302`/`307` redirects, missing/duplicate `<title>`, missing/multiple `<h1>`, missing meta descriptions, missing `<image:image>` sitemap entries, or deploy-time `new Date()` sitemap timestamps.
3. **Apply safe fixes:**
   - Call `protected_pages(site=...)` first; never alter winning `<title>` or `<h1>` tags on Rank-Guard protected pages.
   - Fix dead internal hrefs, add 301 redirects for retired URLs, remove accidental `noindex`, and add missing titles/descriptions/H1s.
   - Run the build check and call `change_record(...)` so Monstly tracks recovery.
