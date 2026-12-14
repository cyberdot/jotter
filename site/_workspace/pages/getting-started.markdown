{
  "title": "Get started",
  "description": "Initialize a Jotter site, configure it, and create posts and pages.",
  "created": "2026-12-13T00:00:00Z",
  "tags": [],
  "slug": "getting-started"
}

[Documentation](/docs.html) / Get started

Run these commands from the directory where you want to keep your site.

## Initialize with a theme

List the available themes, then initialize the site using an ID from the list:

```bash
jotter theme list
jotter init whisper
```

Jotter creates `_workspace` for your source content and `_public` for generated output.
The selected theme is copied into `_workspace/themes/whisper` so you can edit it locally.
Initialization also creates a sample post and an About page.

Do not use `jotter init --force` on a site you want to keep: it deletes the existing workspace
and public output. The command syntax for a forced initialization is `jotter init whisper --force`.

## Update your configuration

Edit `_workspace/config.json` to describe your site. The initial file contains the full set of
settings; for example, update these values in that file:

```json
"name": "My site",
"author": "My name",
"url": "https://example.com",
"description": "Notes from my corner of the web",
"language": "en-gb",
"posts_per_page": 10,
"date_format": "dd MMM yyyy"
```

Set `url` to the final public site URL, including any path prefix. Configure the GitHub username,
theme, sorting, analytics, and comments as needed. Keep the surrounding JSON object and the other
required settings intact.

## Create a post

```bash
jotter post "Hello World"
```

Edit `_workspace/posts/hello-world.markdown`. The file begins with JSON front matter, followed by
Markdown. Update its title, description, date, and tags, then write the post below the JSON block.
Jotter will not overwrite a post with the same filename.

To work on a draft first:

```bash
jotter draft "Working Notes"
jotter publish "Working Notes"
```

`publish` moves the draft into `_workspace/posts`; it does not deploy the site.

## Create a page

```bash
jotter page "Contact"
```

Edit `_workspace/pages/contact.markdown` in the same way. Pages are rendered at the root of the
generated site, for example as `contact.html`.

[Next: Work with themes](/working-with-themes.html)
