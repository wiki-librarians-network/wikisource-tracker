# Wikisource book & page tracker

Live: https://wikisource.toolforge.org/

A dashboard for any language edition of Wikisource. It runs entirely in the browser
and reads public data from the Wikisource, Meta-Wiki and Wikidata APIs.

- **All languages** – every Wikisource edition (from Meta-Wiki's site matrix), with statistics.
- **Book status** – each Index page's Progress field and metadata (title, author, year, publisher…).
- **Page status** – counts of Not created / Without text / Not proofread / Problematic /
  Proofread / Validated pages per book (ProofreadPage API), for selected books or all books.
- **Work remaining** – pages to create, proofread and validate, per book and combined.
- **Wikidata integration** – P1957 (Wikisource index page URL), Wikidata item of the work
  or Index page, or a QID in the Index metadata.
- Filters, sorting, charts, and CSV export with the download date.

## Links

`https://wikisource.toolforge.org/?lang=ml` – opens a language directly. Other parameters:
`limit=200|500|2000|all`, `prefix=…`, `q=…`, `tab=langs`. Short form: `#ml`.

## Deploying on Toolforge

The tool serves `~/public_html` of the `wikisource` tool account, which is a clone of this repo.

First time:

```bash
ssh <shellname>@login.toolforge.org
become wikisource
git clone https://gitlab.wikimedia.org/toolforge-repos/wikisource.git ~/public_html
toolforge webservice php8.2 start
```

Every update (after pushing to this repo):

```bash
ssh <shellname>@login.toolforge.org
become wikisource
~/public_html/deploy.sh
```

`deploy.sh` pulls the latest commit and prints the served page title so you can confirm it.

## Maintainer

Manoj Karingamadathil (User:Manojk), Wiki Librarians Network.

## Licence

MIT – see `LICENSE`.
