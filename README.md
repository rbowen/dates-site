# dates-site

The source for [dates.rcbowen.com](https://dates.rcbowen.com/): Rich Bowen's
Perl modules for calendars, holy days and weekday lore.

Built with [Hugo](https://gohugo.io/), with no theme: the layouts are in
`layouts/` and the one stylesheet is `static/css/site.css`.

## Files

| Path | What it is |
|---|---|
| `hugo.toml` | Site settings, including the front-page art and its credit |
| `content/_index.md` | The front page text |
| `content/modules/*.md` | One page per module; the front matter feeds the cards |
| `content/credits.md` | Where the art comes from |
| `layouts/` | Page templates |
| `static/` | CSS and images |
| `tools/make-module-pages.pl` | Wrote the first module pages; skips pages that exist |

## Build and preview

    hugo server        # http://localhost:1313/
    hugo --minify      # writes public/

## Publish

Copy `public/` to the web server's document root for dates.rcbowen.com.
`public/` is not in git.

## Who made it

The site was set up by an AI agent (Kiro) working with Rich Bowen, who
reviews and edits the content. The front-page art is public domain; see
`content/credits.md`.
