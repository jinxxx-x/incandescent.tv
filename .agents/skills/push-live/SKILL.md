---
name: push-live
description: Publish changes to the live incandescent.tv site by updating main, then confirm the GitHub Pages deploy succeeded. Use when the person asks to push, publish, go live or ship a change, or asks for a change to be made live.
---

# Push live

Publishing means updating `main`. GitHub Actions then deploys `public/` to
https://jinxxx-x.github.io/incandescent.tv/ in about a minute.

The people working on this site may publish freely: when they ask for a
change to go live, do it without asking again. If they ask only to save or
preview, use the preview-changes skill instead.

## Steps

1. Start from the latest `main` (`git pull --rebase origin main`), make the
   edit, check it at desktop and phone width, and commit it with a short
   plain-English message. Run `scripts/bump-cache.sh` first if you changed
   anything in `public/shared/`.
2. From the branch that has the changes (this can be `main` itself):

   ```bash
   scripts/push-live.sh
   ```

   The script:
   - refuses if there are uncommitted changes;
   - refuses if `main` has commits your branch doesn't (someone else pushed);
     in that case run `git pull --rebase origin main`, check the result still
     looks right, and run the script again;
   - pushes your branch to `main` (fast-forward only, never forced);
   - waits for the deploy and reports whether it succeeded (needs the `gh` CLI).
3. Tell the person:
   - it is live, with the URL above;
   - to press Cmd+Shift+R (Ctrl+Shift+R on Windows) if they still see the old
     version;
   - if the deploy failed, say so plainly and share the Actions link.

## If you can't run shell commands

Commit the changed files straight to `main` with your GitHub tools, or open a
pull request into `main` and merge it. Then check the "Deploy to GitHub Pages"
run in the Actions tab and report whether it passed.

## Undo

If something is wrong after going live, revert the last commit on `main` with
`git revert HEAD` and push that (never force-push). Ask the person first.
