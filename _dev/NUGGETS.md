# Nuggets

Ideas and contributions the demo paper carries, organised by concept rather
than by section. Terms in bold are in [GLOSSARY.md](GLOSSARY.md).

Legend: 🟩 in paper · 🟨 partially in paper · 🟥 not in paper.

---

## Reviews as evidence readers can examine

Closed review asks readers to trust a decision; **open reports** let them
check the reviewers' reasoning, expertise and **competing interests**.

🟩 📍 @sec-opr (opening paragraph)

## No verdict without an editor

**Post-publication peer review** has no **editorial decision** to advise on,
so the banner reports who reviewed which version and how they assessed it.
Reviewers' assessments are shown separately, never averaged, since reviewers
often disagree.

🟩 📍 @sec-ppr, @sec-scales

## Reviews tied to versions

Papers made with Quarto are **living documents**, so a review is only
meaningful for the version it read. Each review records version, commit and
render date; the banner separates reviews of the current version from older
ones.

🟩 📍 @sec-principles (Transparency), @eq-state, @tbl-states

## Reviewers can rerun the paper

A paper rendered from public source is **reproducible**, so a reviewer can
check results against the code, which closed review of a PDF rarely allows.

🟨 principle only; no mechanism or example
📍 @sec-principles (Reproducible)

## Reviews stored with the paper

Reviews live in the authors' own repository (**decentralised**), unlike
**preprint review** platforms that keep reviews apart from the paper. The
cost is that authors can delete them.

🟩 📍 @sec-principles (Decentralised), @sec-limits

## Comments on the text itself

**Passage comments** replace "page 7, line 23" with a link to the block, and
block identifiers keep comments attached when other text changes.

🟩 📍 @sec-how (Passage comments)

## Pseudonymous, not anonymous

Signed by default; a **pseudonymous review** protects reviewers from authors
and readers but not from the service operator. Mapped to NISO's
**identity transparency**, this is a reviewer hidden from author and
readers.

🟨 NISO mapping not in paper
📍 @sec-identity

## Descriptive scales, not scores

Defined terms on independent **scales**, after the **eLife assessment**
vocabulary, rather than numeric scores that invite averaging.

🟩 📍 @sec-scales

## Positioning in Publish, Review, Curate

quarto-opr provides the "review" step of **Publish, Review, Curate** for
papers that are already published, without a curator.

🟥 candidate for @sec-opr
