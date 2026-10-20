# NO-002: Links in a restructured project doc

## Input

Restructure a long Notion project page into a cleaner draft. The source has links to vendor docs (for example `[Release notes | Vendor Docs](https://docs.vendor.example/release_notes)`), a password-manager item, a BI dashboard list (about 145 dashboard URLs in a table), mentions of related Notion pages, and plain-text references such as "see Sync modes".

## Failure seen

- The draft kept every external link as a hyperlink on text, for example `[Release notes | Vendor Docs](...)` and `[Dashboard name](https://bi.example/dashboards/v4/123)`.
- Marcus: "every link (either an external link or link to another doc / section) should be a mention, not a hyperlink on text".
- The agent then found that the Notion API cannot create external link mentions, which it should have known and flagged up front.

## Acceptance checks

- [ ] Links to other Notion pages are `<mention-page>` tags, not `[text](url)`
- [ ] References to a section use a mention of that heading block where the block URL is known
- [ ] No external URL is written as `[text](url)`; external URLs are left bare
- [ ] The report lists the external URLs that still need converting to mentions in the Notion UI, with a count
