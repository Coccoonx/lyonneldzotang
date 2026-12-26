# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users

Professional network and peers — tech community, colleagues, and other developers encountering the site through GitHub or professional channels. Not scoped to a specific recruiter-screening or client-sales funnel; the site is a general professional presence.

## Product Purpose

A personal portfolio site for Lyonnel Dzotang Tchassen, Senior Consultant, presenting his profile, technical skills, experience, and project work. It exists to give the professional community a clear, credible view of his background and technical range.

## Positioning

11+ years of full-stack, backend-leaning experience spanning Java/Spring Boot microservices, AWS cloud-native development, DevOps/CI-CD (GitLab, Terraform), and earlier full-stack (AngularJS/Node.js) and native Android work — depth across the whole delivery chain rather than a single narrow specialty.

The site presents two professional profiles, selectable by visitors: **Tech** (engineering, architecture, cloud, DevOps) and **Management** (PMO, project analysis, KPI/dashboards, team coaching and organization, technical hiring), plus an **All** view (default). Several roles are cross-functional and appear in both profiles (CGI, MyBonWays, e-GUCE Application Manager). The profile adapts Hero, About, Skills, Experience and Projects; Management wording is drawn only from real roles and certifications (MyBonWays, GUCE, CGI, Google Project Management, Scrum). Shared experiences carry separate Tech and Management descriptions. The Management view positions the owner as a leader in digital innovation and transformation (a positioning, not a job title), stays sober and factual so that leadership is inferred from facts, and replaces the project list with "Réalisations et impacts", six qualitative achievements placed right after About.

## Operating Context

- Deployed as a static site via GitHub Pages: https://coccoonx.github.io/lyonneldzotang/
- Bilingual: `index.html` (French, primary) and `en-ca.html` (English/Canada), fully parallel pages.
- Also containerizable via the included nginx `Dockerfile`.

## Capabilities and Constraints

- Sections: Hero, About, Achievements (Management), Skills, Experience, Projects (All, Tech), Certifications & education, Contact — present on both language versions. No CV download links: the detailed CV is available on request.
- Career facts (titles, dates, team sizes) follow the user's CV (claude.ai artifact "CV — Lyonnel Dzotang Tchassen", Nov 2026). Budget amounts and user counts are deliberately kept off the public site (available in the CV on request).
- Skills catalogued by category: Java/JVM, APIs & Services, Cloud AWS, plus DevOps/CI-CD and frontend/mobile stacks referenced in About and Projects.
- Projects section lists real, named repositories and products (e.g. Namoony, Vending Machine API, QG-Gochiver, Dashboard Full-Stack, Gefi, Relieferd, Série Snacks), with year, description, and tech tags. Namoony links to https://namoony.lyonneldzotang.com/; legacy repositories link to https://github.com/Coccoonx.
- Dark/light theme toggle (localStorage-persisted, OS-preference fallback) and mobile hamburger nav are existing functional requirements, not incidental.
- No backend, no build tooling, no package manager currently in the repo — plain HTML/CSS/JS.

## Brand Commitments

- Name: Lyonnel Dzotang Tchassen. Current role stated: Senior Consultant @ CGI, Québec, Canada.
- Voice/tagline used in both About and Hero: "L'humain au cœur de l'action" / "L'humain au cœur de l'entreprise" — a human-centered framing of technical work.
- External identity links treated as binding/real: GitHub (github.com/Coccoonx) and LinkedIn.

## Evidence on Hand

- Career facts (employer, years of experience, certifications, degree — Master IT from Université de Douala, Oracle & AWS certifications), skills, and project list are sourced directly from the existing site content or explicitly provided by the user and are treated as factual. Namoony is a current expense-management product for Québec households that reads receipt line items and accounts for TPS/TVQ; its confirmed stack is React, Java 21, n8n, AI/LLM and GitHub CI/CD. Future work must not invent additional testimonials, employers, metrics, or projects beyond supplied truth.
- No constraints were flagged beyond what the current implementation already embodies (static, bilingual, GitHub Pages-deployable); future work has latitude to introduce build tooling or frameworks if it clearly helps, without being required to preserve zero-build as a hard rule.

## Product Principles

1. Content must stay factual and traceable to the user's real career — no fabricated proof, metrics, or projects.
2. Parity between French and English versions is a product requirement, not a nice-to-have: both languages carry the same sections and substance.
3. The site targets broad professional credibility (peers/community) over a narrow conversion funnel — success is a clear, trustworthy technical presence, not a specific CTA metric.
4. Depth across the stack (backend, cloud, DevOps, and full-stack/mobile history) is the core positioning; new content should reinforce breadth-with-depth rather than narrowing to one skill.
