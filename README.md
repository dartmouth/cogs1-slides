# COGS 1 slides

Lecture slides for COGS 1: Introduction to Cognitive Science at Dartmouth. Each deck is written in Markdown (Quarto), rendered as a reveal.js presentation, and published with GitHub Pages.

**This repository and its site are public.** Anyone on the internet can read everything here, including the source of every slide and its speaker notes.

## Before you commit, check that the deck has:

- **No student data.** No names, photos, grades, NetIDs or student work, and no screenshots of Canvas or email. Read `DATA-POLICY.md` in the private `cogs1` repo. The same check runs here.
- **No answer keys or exam content.** Those stay in `cogs1` under `assessments/`.
- **Nothing private in speaker notes.** reveal.js ships the notes inside the published page. Anyone can press `S` and read them.
- **A credit for every figure.** See the open question below.

## Open question: figures from papers and textbooks

A figure copied from a published paper or textbook is more defensible on a classroom screen than on a public website. **We haven't decided how to handle this yet.** Until we do:

- Put a source credit on the slide for every figure that isn't your own.
- Prefer figures you made yourself or ones under an open license (for example, CC-BY papers).
- If you aren't sure about a figure, leave it out of this repo. Keep it in the private `cogs1` repo and show it in class from there.

## Adding a lecture

1. Copy `lectures/00-template.qmd` to `lectures/NN-topic.qmd` (for example `lectures/03-perception.qmd`).
2. Put images in `lectures/images/`.
3. Add a link to the deck in `index.qmd`.
4. Preview it locally with `quarto preview lectures/03-perception.qmd`.
5. Commit and push to `main`. The GitHub Action renders the site and publishes it within a few minutes.

To print or hand out a PDF, open a deck, press `E` for print view, then print to PDF from the browser.

## Setup

Install [Quarto](https://quarto.org/docs/get-started/). Then:

```sh
git clone https://github.com/dartmouth/cogs1-slides.git
cd cogs1-slides
sh scripts/install-hooks.sh     # the student-data check, once per clone
quarto preview                  # serves the whole site locally
```

## Terms

Decks are edited in place from year to year. At the end of each term, tag this repo and `cogs1` with the term name (`git tag 2027F && git push --tags`), so the slides used in any term can be recovered.
