---
name: push-live
description: Publish reviewed changes to the live incandescent.tv site by updating main, then confirm the GitHub Pages deploy succeeded. Use ONLY when the person explicitly says "push live", "publish", "go live" or "ship it".
---

# Push live

Publishing means updating `main`. GitHub Actions then deploys `public/` to
https://jinxxx-x.github.io/incandescent.tv/ in about a minute.

**Only do this when the person has explicitly asked to push live in this
conversation.** A request to "save" or "commit" is not a request to go live.

## Steps

1. Make sure the changes are committed (use the preview-changes skill first).
2. From the branch that has the changes:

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

Open a pull request from your branch into `main` and merge it (no squash
needed). Then check the "Deploy to GitHub Pages" run in the Actions tab and
report whether it passed.

## Undo

If something is wrong after going live, revert the last commit on `main` with
`git revert HEAD` and push that (never force-push). Ask the person first.
