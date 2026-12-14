{
  "title": "Build, preview, and publish",
  "description": "Generate a Jotter site, preview it, and publish it with GitHub Pages.",
  "created": "2026-12-13T00:00:00Z",
  "tags": [],
  "slug": "build-and-publish"
}

[Documentation](/docs.html) / Build, preview, and publish

## Build

From your site directory, run:

```bash
jotter build
```

Jotter renders and validates the site before replacing `_public`. A failed build leaves the
previous output available. A successful build replaces the whole output directory, so do not keep
hand-edited files or a separate Git repository inside `_public`.

## Preview

```bash
jotter server
```

Open [http://localhost:5000](http://localhost:5000). To use another listener address, run
`jotter server --urls http://127.0.0.1:8080`. Rebuild after changing source files, then refresh
the browser.

## Publish pre-generated output with GitHub Pages

GitHub Pages branch publishing supports the repository root or `/docs`, not an arbitrary
`_public` folder. This workflow builds locally and commits the result:

1. Create a GitHub repository and keep your Jotter site source in it, for example under `site/`.
   Set `_workspace/config.json`'s `url` to your intended public address and build the site locally.
2. Copy the **contents** of `site/_public` into the repository's `docs/` directory. Remove stale
   generated files from `docs/` when they no longer exist in `_public`; keep any files you intend
   to maintain separately. Add an empty `.nojekyll` file to `docs/`.
3. Review and commit the workspace and `docs/`, then push them to GitHub. Avoid committing drafts
   or other private content to a public repository.
4. In the repository's **Settings > Pages**, choose **Deploy from a branch**, select your branch
   and `/docs`, and save. GitHub deploys the committed files; Jotter does not run in CI.
5. Open the published URL after deployment and check the pages and assets.

For a custom domain, configure it in GitHub Pages and ensure the generated `CNAME` contains your
domain. A project site at `https://<user>.github.io/<repository>/` uses a path prefix: some Jotter
themes use root-relative links and may need their links and asset paths adjusted for that prefix.
Setting `url` alone does not rewrite those links.

You can keep `site/_public` out of Git if `docs/` is the committed output. GitHub Pages deployment
still uses a GitHub Actions workflow, even when publishing directly from a branch.
See [GitHub's publishing source guide](https://docs.github.com/en/pages/getting-started-with-github-pages/configuring-a-publishing-source-for-your-github-pages-site)
for details.
