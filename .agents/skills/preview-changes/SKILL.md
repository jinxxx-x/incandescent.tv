---
name: preview-changes
description: Save edits to the incandescent.tv site and push them to a review branch on GitHub without changing the live site. Use after making any change to the site, or when asked to "save", "commit", "push for review" or "show me the changes".
---

# Preview changes (not live)

Use this after editing the site. It commits the work to a review branch and
pushes it to GitHub. **It never changes the live site.**

## Steps

1. Make the edit in `public/`.
2. If you changed anything in `public/shared/`, the script bumps the cache
   numbers for you. If you are not using the script, run
   `scripts/bump-cache.sh` yourself.
3. Check it:
   - Run `scripts/serve.sh` and open http://localhost:8788, or
   - Take screenshots at 1440px and 390px wide if you can.
4. Commit and push to the review branch:

   ```bash
   scripts/preview.sh "Short description of the change"
   ```

   This uses the branch `preview`. To use another name:
   `scripts/preview.sh "message" my-branch`.
5. Tell the person:
   - what changed, in plain words;
   - the compare link the script prints;
   - that it is **not live yet**, and to say "push live" when ready.

## If you can't run shell commands

Do the same with your GitHub tools: commit the changed files to a branch other
than `main` (for example `preview`), then share the link to the branch or open
a pull request into `main`. Do not commit to `main` directly.

## Don't

- Don't push to `main` from this skill.
- Don't force-push.
