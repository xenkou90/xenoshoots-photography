# Xeno Shoots — Photography Portfolio

[![CI](https://github.com/xenkou90/xenoshoots-photography/actions/workflows/ci.yml/badge.svg)](https://github.com/xenkou90/xenoshoots-photography/actions/workflows/ci.yml)

Portfolio website for Xeno Shoots, a product photographer based in Greece, live at **[xenoshoots.site](https://xenoshoots.site)**. It's a ground-up rebuild of the original site, moving from vanilla HTML, CSS and JavaScript to **Next.js, React, TypeScript and Tailwind CSS**.

> **Status:** live since December 2026. The original version's source remains at [xenoshoots-portfolio](https://github.com/xenkou90/xenoshoots-portfolio).

## Why rebuild it

The original site worked, but its structure made it hard to maintain:

- The sidebar, mobile navigation and modals were copied into every HTML page, so content drifted apart between pages.
- Behavior and styling were connected only by class names across separate files. For example, one CSS rule silently overrode the lightbox's click handling in the JavaScript.
- Gallery images were hidden by default and revealed by JavaScript, so a single script error would hide every photo.
- Full-resolution photos were served as small thumbnails.
- The canonical and social metadata pointed to an old domain.

The goal is the same visual identity, with a component-based, typed and accessible implementation.

## Tech stack

- [Next.js](https://nextjs.org) 16 (App Router), exported as a fully static site
- React 19 and TypeScript (strict mode)
- Tailwind CSS 4 with a restricted, custom color palette
- Self-hosted fonts via `next/font` (Cormorant Garamond and Inter)
- Responsive WebP images generated at build time with `sharp`
- ESLint (including Tailwind class checks) and Prettier
- [Playwright](https://playwright.dev) end-to-end tests in Chromium and WebKit, with [axe](https://github.com/dequelabs/axe-core) accessibility scans
- GitHub Actions CI

## Getting started

Requires [Node.js](https://nodejs.org) 26 (LTS). With [nvm](https://github.com/nvm-sh/nvm), `nvm use` picks up the version from `.nvmrc`.

```bash
nvm use
npm ci
npm run dev
```

Then open http://localhost:3000.

| Command             | What it does                                                                                |
| ------------------- | ------------------------------------------------------------------------------------------- |
| `npm run dev`       | Start the development server                                                                |
| `npm run format`    | Format all files with Prettier                                                              |
| `npm run lint`      | Check the code with ESLint                                                                  |
| `npm run typecheck` | Check types with TypeScript                                                                 |
| `npm run build`     | Build the static site into `out/`                                                           |
| `npm run test:e2e`  | Run the end-to-end and accessibility tests against `out/` (build first)                     |
| `npx serve out`     | Preview the production build locally                                                        |
| `npm run deploy`    | Build and upload a new release to the server (only from a clean `main` that matches GitHub) |

## Deployment

The site is a static export served by nginx on a Hetzner server running Ubuntu. HTTPS certificates come from Let's Encrypt and are renewed automatically by Certbot.

```bash
npm run deploy
```

The deploy script runs only from a clean `main` that matches GitHub, so everything deployed has passed CI. It builds the site, uploads `out/` with rsync into a new release folder on the server, and switches the `current` link to it. The five newest releases are kept. It connects to an SSH host named `xeno-vps`, defined in `~/.ssh/config`.

```
/var/www/xenoshoots-photography/
├── releases/<date>-<commit>/   one folder per deploy
└── current -> releases/...     the live release, served by nginx
```

The nginx configuration is versioned in [`deploy/nginx/xenoshoots.site.conf`](deploy/nginx/xenoshoots.site.conf). To change it, copy it to the server, install it as `/etc/nginx/sites-available/xenoshoots.site`, test with `sudo nginx -t`, and apply with `sudo systemctl reload nginx`.

### Rolling back

List the releases, then point `current` at the one to restore:

```bash
ssh xeno-vps "ls /var/www/xenoshoots-photography/releases"
ssh xeno-vps "cd /var/www/xenoshoots-photography && ln -sfn releases/RELEASE_NAME current.new && mv -T current.new current"
```

Replace `RELEASE_NAME` with a folder name from the list. The switch is instant.

## Workflow

- `main` is protected and always deployable. All work happens on feature branches.
- Every pull request is checked by GitHub Actions: formatting, linting, type checking, a production build, and end-to-end and accessibility tests at desktop and mobile sizes. A pull request can't be merged unless all checks pass.
- Commits follow [Conventional Commits](https://www.conventionalcommits.org).
- Pull requests are merged with rebase merging, so every individual commit stays visible in a linear history.
- Milestones are tagged, starting with `v0.1-foundation`.

## Roadmap

- [x] Project foundation: static export, fonts, color tokens, metadata, icons
- [x] Site layout: sidebar, mobile header and navigation
- [x] Home page
- [x] Gallery with an accessible lightbox
- [x] Contact modal
- [x] Build-time image optimization
- [x] Search engine basics: robots.txt, sitemap and structured data
- [x] Custom 404 page
- [x] Accessibility and performance review
- [x] Deployment to production

## Copyright

All photographs and branding © Xeno Shoots. All rights reserved.
