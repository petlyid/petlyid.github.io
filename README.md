# petlyid.github.io

The permanent address printed in every Petly ID QR tag: `https://petlyid.github.io/t/CODE`.

While the app runs, this site only forwards visitors to it:

- `/t/CODE` → `https://petlyid.onrender.com/t/CODE` (switch to petlyid.se once that domain is verified) (done by `404.html`, which GitHub Pages
  shows for every path without a file)
Tag addresses are forwarded by `404.html`. The start page `/` is a static copy of the
app's start page (same markup, `css/style.css`, fonts and QR code), with its links pointing
to the app. Add more content to `index.html` inside `<main>`.

When the app's design changes, copy `src/main/resources/static/css/` from the app repo
into `css/` again.

If the app moves to a new domain, change the `APP` line in `404.html` and replace
`https://petlyid.onrender.com` in `index.html`. The printed tags never change.

If the app is shut down, replace the forwarding with a static archive: one file per tag
at `t/CODE/index.html`. Real files win over `404.html`, so archived tags show their page
and unknown codes still forward.

**Never delete or rename the `petlyid` organization or this repository.** Someone else
could take the name and every printed tag would point to them.
