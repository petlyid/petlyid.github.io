# petlyid.github.io

The permanent address printed in every Petly ID QR tag: `https://petlyid.github.io/t/CODE`.

While the app runs, this site forwards tag visitors to it:

- `/t/CODE` → `https://petlyid.onrender.com/t/CODE` (switch to petlyid.se once that domain is verified) (done by `404.html`, which GitHub Pages
  shows for every path without a file)

Tag addresses are forwarded by `404.html`. The start page `/` is a static copy of the
app's start page (same markup, `css/style.css`, fonts and QR code), with its links pointing
to the app. Add more content to `index.html` inside `<main>`.

When the app's design changes, copy `src/main/resources/static/css/` from the app repo
into `css/` again.

If the app moves to a new domain, change the `APP` line in `404.html` and replace
`https://petlyid.onrender.com` in `index.html`. The printed tags never change.

## Switching to the static site (when the app is shut down)

The app can export every tag page as a static, read-only site: Admin → "Exportera statiskt
arkiv (zip)". Publishing that zip here replaces the forwarding: `/t/CODE` then shows the
pet's page straight from GitHub Pages, with its photo, only the contact details the owner
chose to show, and no tag codes as text. Unknown addresses show "Brickan hittades inte",
and `/privacy/` has the privacy policy.

Do this only when the app is going away, after owners have had the email the privacy
policy promises. While the app runs, keep the forwarding: static pages don't change when
owners edit their pets.

1. In the app: Admin → "Exportera statiskt arkiv (zip)". You get `petly-archive-DATE.zip`.
2. Here on github.com: open the `upload/` folder → Add file → Upload files → drop the zip →
   Commit changes. (The web upload takes files up to 25 MB. For a bigger zip, add it with
   GitHub Desktop or `git push` instead.)
3. Actions tab → "Publish static archive" → Run workflow.

The workflow (`scripts/publish-archive.sh`) first checks the zip and stops, changing
nothing, if anything looks wrong (missing files, a script or form on a page, a tag page
that shows its code). Then it replaces `index.html`, `404.html`, `css/`, `images/`,
`privacy/` and `t/` with the zip's files, deletes the zip and commits to `main`. GitHub
Pages is live a minute or two later. To update the archive, do the same steps with a new
zip: tag pages that are no longer in the zip are removed.

To go back to forwarding, revert the "Publish static archive" commit on `main`.

To remove one archived pet page (for example an owner asks), delete its `t/CODE/` folder
and commit. Old versions stay in this public repository's history, so for a full removal
the history has to be rewritten too.

**Never delete or rename the `petlyid` organization or this repository.** Someone else
could take the name and every printed tag would point to them.
