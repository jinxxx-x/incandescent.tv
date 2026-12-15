# incandescent.tv — instructions for AI agents

This file is for any coding agent (ChatGPT / Codex, Claude, others) working on
this repository. Read it before changing anything.

## What this is

The marketing site for Incandescent Studios: plain static HTML/CSS/JS, no build
step.

- `public/` is the whole site. `public/index.html` is the home page;
  styles and scripts are in `public/shared/`; images in `public/images/`;
  the hero video in `public/video/`.
- Pushing to `main` deploys `public/` to GitHub Pages
  (`.github/workflows/deploy.yml`). **A push to `main` is a push to the live
  site.**
- Live URL: https://jinxxx-x.github.io/incandescent.tv/

## The two rules

1. **Never push to `main` unless the person has explicitly said to push live**
   ("push live", "publish", "ship it"). Everything else goes to a review branch.
2. **Never force-push** and never rewrite history on `main`.

## Workflow

| Step | Command | Live? |
|---|---|---|
| See it locally | `scripts/serve.sh` then open http://localhost:8788 | No |
| Save + share for review | `scripts/preview.sh "What changed"` | No |
| Publish | `scripts/push-live.sh` | **Yes** |

Step-by-step instructions are in the skills:

- `.agents/skills/preview-changes/SKILL.md`
- `.agents/skills/push-live/SKILL.md`

## House rules for edits

- After editing anything in `public/shared/`, run `scripts/bump-cache.sh`
  (`scripts/preview.sh` does this for you). It raises the `?v=` number so
  visitors' browsers load the new file.
- Keep the site to two typefaces: **Cormorant Garamond** (headlines) and
  **Instrument Sans** (everything else, including the logo).
- Keep the type scale: 72 / 44 / 30 / 20 / 16 / 12 px desktop. Use the
  `--type-*` variables in `styles.css`, not new sizes.
- Check phone width (390px) as well as desktop before asking to push live.
- Commit messages: one short line saying what changed, in plain English.
- Don't add frameworks, build tools or new fonts without asking.
