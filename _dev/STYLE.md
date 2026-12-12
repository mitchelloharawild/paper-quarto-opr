# Prose style

The voice to reproduce when drafting or revising `index.qmd`. Distilled from
the author's revisions of the Introduction and Open peer review sections, and
adapted from the mixtime paper's `_dev/STYLE.md`
(`../paper-mixtime-granularities`). Read this file before drafting, alongside
[NARRATIVE.md](NARRATIVE.md) (section purposes) and
[GLOSSARY.md](GLOSSARY.md) (terms).

## Voice

Plain, declarative and economical. The paper also serves as a demo that
readers are asked to review, so it explains what the extension does and why,
without arguing at length. Claims are stated and limited by scope
("typically", "most"), not hedged ("may", "arguably"). Trade-offs are stated
plainly, with both sides.

## Naming

- Call the document **this paper** ("the paper's repository"). Do not call
  it a "demo paper"; say instead that it also serves as a demo.
- Call the software **the extension** or quarto-opr. The server is **the
  service**.
- People: **reviewers** write reviews; **authors** own the paper and its
  repository; **readers** read the page. Do not use "user" except for the
  software's own settings.

## Paragraphs

- Open with the point, then the reason or example, then the consequence.
- Never start a paragraph with a cross-reference (`@sec-...`). Put pointers
  in parentheses at the end of a clause: "(@sec-identity)".
- The Introduction's roadmap gives each section one clause with its own verb
  and puts the pointer at the end.
- Short paragraphs: usually 3--6 sentences.

## Sentences

- **Never start a sentence with a tool name** (quarto-opr, Quarto,
  R Markdown, GitHub, Zenodo). Rephrase: "This paper presents
  quarto-opr ...", "Since then, R Markdown and Quarto have ...".
- **No comma chains.** A sentence with three or more comma-separated parts
  is split or reworked. Fold appositives into the clause and drop commas
  before "but" or "as" that are not needed.
- **No short bridge openers** ("However,", "Moreover,", "Therefore,",
  "Also,"). "In contrast," is allowed because it adds meaning. Otherwise let
  the sentence carry the link (e.g. "still", "so").
- **No idioms** ("behind closed doors", "out of sight", "buckles under").
  Use plain, literal wording that international readers follow.
- **No em-dashes.** Use a colon for elaboration and `--` for ranges.
- Contrasts stay in one sentence ("rather than", "while", "whereas").
- Examples go in parentheses: "(e.g. Zenodo, with a DOI each)", with no comma
  after "e.g.".

## Terminology

- Use the terms in [GLOSSARY.md](GLOSSARY.md), which follow Ross-Hellauer's
  seven traits, ANSI/NISO Z39.106-2023 and NASEM (2019). Reuse a term
  verbatim; do not alternate synonyms (e.g. *signed* vs *named*).
- Say "anonymised", never "blind" (NISO).
- *Reproducible* means the same data and code give the same results. It does
  not mean that reviews are linked to versions (that is *versioning*), and it
  is not a synonym of *replicable*.
- Interface labels are quoted as they appear on screen ("Protect my
  identity", the form's "Preview" tab), like other text the page displays
  ("edited since"). Never bold or italicise them: italics are for concepts.
  When describing what a feature does rather than naming its control, use the
  concept (*pseudonymous review*).
- Figure captions describe what the figure shows, including what in it
  responds, and do not instruct the reader ("press", "click"). No bold.

## Mechanics

- Australian spelling (decentralised, recognised, anonymised); serial comma
  only where the list would otherwise be ambiguous; sentence-case headings.
- Tool and repository names in plain text, with a link at first mention;
  configuration keys, file names and literal values in backticks.
- Every heading that is referred to has a label `sec-<topic>`.
- Tables and figures have captions that state what they show.

## Citations

- Existing keys only: `[@key]`.
- A new citation is written as `[<!-- TODO cite DOI <doi> -->]`, with the
  DOI checked first. Never edit `references.yaml` by hand: the author adds
  entries with the Zotero picker.
- Cite by role and give a concrete detail from the source (a year, a
  percentage, a count) rather than a vague claim.

## Stance

- "We" for the authors' decisions and requests to readers ("we ask you to
  ..."); otherwise third person.
- Describe other platforms by their design, never by their failures, except
  where a closure is the point (Distill, PubMed Commons).
- No marketing words (powerful, seamless, novel) and no priority claims
  ("the first").
- Limitations are stated as plainly as features.

## Checklist

1. The document is called the paper.
2. No sentence starts with a tool name; no paragraph starts with `@sec`.
3. No comma chains, idioms, em-dashes, or bridge openers.
4. Terms match the glossary and are used verbatim.
5. New citations are TODO DOI comments.
6. Australian spelling, sentence-case headings.
