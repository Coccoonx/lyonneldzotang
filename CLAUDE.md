# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project overview

Static personal portfolio site for Lyonnel Dzotang Tchassen (Senior IT Developer), served at https://me.lyonneldzotang.com/ by an nginx container on a VPS (`Dockerfile`), redeployed automatically on every push to `main` by `.github/workflows/deploy.yml` (SSH key restricted on the VPS to a single deploy script). No build system, package manager, or framework — plain HTML5, CSS3, and vanilla JS embedded directly in the HTML pages.

## Commands

There is no build/lint/test tooling in this repo (no `package.json`). Development is edit-and-preview:

- Preview locally: open `index.html` / `en-ca.html` directly in a browser, or serve the directory with any static file server (e.g. `npx serve .`).
- Docker: `docker build -t lyonneldzotang .` then `docker run -p 8080:80 lyonneldzotang` serves the site via nginx (`Dockerfile` copies an explicit list of site files and `.dockerignore` excludes everything else, so internal files and `.git` are never published: add any new public file to both).

## Architecture

- **Two parallel, fully self-contained HTML pages** — `index.html` (French) and `en-ca.html` (English/Canada). There is no templating or shared includes: each page duplicates the full markup. **Any structural, styling, or behavioral change must be applied to both files identically** — this is the single most important thing to remember when editing.
- **Shared assets**: `styles.css` (CSS custom properties in `:root`), `theme-init.js` (loaded synchronously in `<head>`, resolves state before paint) and `script.js` (deferred, all behavior). Language-specific strings in `script.js` branch on `document.documentElement.lang`.
- **Theming**: `data-theme` on `<html>`, resolved in `theme-init.js` (localStorage `theme`, falling back to `prefers-color-scheme`). Light is the `:root` base; dark overrides live under `[data-theme='dark']`.
- **Professional profile switch** (`all` | `tech` | `management`): `data-profile` on `<html>`, resolved in `theme-init.js` from `?profil=` / `?profile=` (aliases `tout`, `gestion`), then localStorage `profile`, default `all`. Content is tagged with `data-profiles="tech management"` (space-separated) at two levels: `.timeline-item` (shown if any of its roles match) and `.timeline-role-block` (one per role when an employer has several, e.g. GUCE). Filtering is pure CSS in `styles.css`; `script.js` syncs both `.profile-switch` radiogroups (hero + Experience toolbar), the `#profileStatus` live count, the URL and the language-switch links, and sends a GA4 `profile_switch` event. Without JS no `data-profile` is set, so everything shows and the switches are hidden. When adding an experience, give it `data-profiles`: without it, the entry shows in every view and is left out of the count. The same `data-profiles` filter also tags skill categories, certifications and project cards. Alternative wordings (hero focus line, About paragraphs, highlights and facts, Skills content, `.timeline-tasks` and `.timeline-tech` of roles shared by several profiles, Projects / Achievements nav links) use `data-variant="all tech"` / `"management"` etc.: exactly one variant per mode must match, and without JS the `all` variant shows. Any `[data-profile-set]` button switches the profile. Two sections are profile-specific: `#achievements` ("Réalisations et impacts", Management only, right after About: problem, role and publishable outcome visible, actions in a `<details>`) and `#projects` (All and Tech). `[data-profile-goto]` also scrolls to a section after the switch.
- **Management tone**: sober and factual. State real responsibilities with precise verbs, no management buzzwords, no skill labels on experiences, and omit an outcome rather than invent one.
- **Confidentiality**: hidden variants are still in the public HTML source. Never add an internal figure, amount, client name or project name that is not already published, in any profile, language, comment or metadata, without the owner's explicit approval. Keep hierarchical management (MyBonWays) distinct from functional leadership (CGI).
- **Page sections** (same section `id`s in both language versions): `#home` (hero), `#about`, `#achievements` (Management), `#skills`, `#experience`, `#projects` (All, Tech), `#certifications`, `#contact` (no CV download links; the CV is available on request). The DOM order serves every profile: do not reorder with CSS. Nav links and the scroll spy in `script.js` rely on these ids matching between the nav markup and the sections.
- **`script.js` responsibilities**: theme toggle persistence, mobile hamburger menu, active nav link on scroll, timeline entry animation, GA4 custom events, profile switch.
- `favicon.svg` is the shared site icon.
