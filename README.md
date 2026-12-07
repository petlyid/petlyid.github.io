# petlyid.github.io

The permanent address printed in every Petly ID QR tag: `https://petlyid.github.io/t/CODE`.

While the app runs, this site only forwards visitors to it:

- `/t/CODE` → `https://petlyid.onrender.com/t/CODE` (switch to petlyid.se once that domain is verified) (done by `404.html`, which GitHub Pages
  shows for every path without a file)
- `/` → `https://petlyid.onrender.com/`

If the app moves to a new domain, change the `APP` line in `404.html` and the two
links in `index.html`. The printed tags never change.

If the app is shut down, replace the forwarding with a static archive: one file per tag
at `t/CODE/index.html`. Real files win over `404.html`, so archived tags show their page
and unknown codes still forward.

**Never delete or rename the `petlyid` organization or this repository.** Someone else
could take the name and every printed tag would point to them.
