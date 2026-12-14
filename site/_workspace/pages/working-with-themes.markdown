{
  "title": "Work with themes",
  "description": "Find, install, customize, and validate Jotter themes.",
  "created": "2026-12-13T00:00:00Z",
  "tags": [],
  "slug": "working-with-themes"
}

[Documentation](/docs.html) / Work with themes

Browse the [theme gallery](/theme-gallery.html) to see previews of the available themes.

## Find a theme

Run `jotter theme list` to see the current catalog and theme IDs. The catalog can change, so use the
command rather than relying on a fixed list. On first use, Jotter may download the catalog and the
selected theme.

```bash
jotter theme list
jotter init whisper
```

## Change an existing site's theme

Copy a catalog theme into the site, select it, and rebuild:

```bash
jotter theme copy architect
jotter theme use architect
jotter build
```

`theme copy` refuses to overwrite an existing local theme. If it is already installed, select it
with `theme use` without copying it again.

## Customize or create a theme

The selected theme lives under `_workspace/themes/<theme-id>`. Its `theme.json` declares the
templates and assets; edit those project-local files to customize your site. You can also create a
minimal theme:

```bash
jotter theme new custom
jotter theme use custom
jotter theme validate custom
jotter build
```

Use `jotter theme validate` to validate all available and project-local themes, or supply an ID to
validate a specific theme.

## Refresh the catalog

```bash
jotter theme update
jotter theme update architect
```

These commands refresh the catalog or a cached theme. They do **not** overwrite the editable theme
already installed in your workspace; preserve your changes when applying an update.

[Next: Build, preview, and publish](/build-and-publish.html)
