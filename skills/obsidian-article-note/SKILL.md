---
name: obsidian-article-note
description: Creates an empty Obsidian note for an article in Marcus's vault, with properties filled from the article page and no summary. Use when Marcus says "o <url>", or asks to init, create or start a note, doc or boilerplate for an article, post or blog URL.
---

# Obsidian article note

Produces one note in Marcus's Obsidian vault with its properties filled and its body left for Marcus to write.

## Vault

- Vault root: `~/Library/Mobile Documents/iCloud~md~obsidian/Documents/Marcus`.
- Templates: `Career/Study/_templates/`. Read its `README.md` before choosing a template or folder.
- Default folder when Marcus names none: `Career/Study/Data Engineering/0. Misc`.

## Steps

1. Read the article page's metadata: exact title, author, publish date. Use `og:title`, `author` and `datePublished` from the HTML when the page text does not show them.
2. Pick the template: `Reading - Substack article` for a Substack post, otherwise `Reading - Article note`.
3. Pick the folder: the one Marcus names, else the author's folder when it exists, else the default folder.
4. Name the file by the article's short topic in a few words, as the existing notes in that folder are named.
5. Create the note from the template:
   - Fill every property you can verify from the page: `author`, `title` (exact, quoted), `source` (clean URL without `utm_` or `r=` parameters), and for Substack also `published`, `read` (today) and `access`.
   - Replace any template placeholder such as `{{date:YYYY-MM-DD}}` with the real value.
   - Keep the template's headings with empty bullets and checkboxes.
   - Delete the template's `<!-- … -->` instruction comment.
6. If the template asks for it, add the note to the author note's Articles list.

## Rules

- Never summarise the article or write notes, key ideas or questions in the body. Marcus writes them himself.
- Leave a property empty rather than guess its value.
- Never overwrite an existing note; report it instead.

## Done when

- The note exists at the chosen path, its properties match the article page, and its body contains only the template's empty headings.
- The reply gives a link to the note and lists the properties filled.
