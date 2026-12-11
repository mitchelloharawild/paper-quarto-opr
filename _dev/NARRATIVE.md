# Narrative map

Section-by-section map of what the demo paper's argument needs to do. See
also [STYLE.md](STYLE.md) for the prose voice, [GLOSSARY.md](GLOSSARY.md) for
terms, and [NUGGETS.md](NUGGETS.md) for the ideas the sections carry.

Written 2026-12-11 from `index.qmd` at commit `94663f3`.

## Section identities

Each section has one purpose. Content that belongs to a later section does not
appear earlier, and vice versa.

| § | Section | Purpose |
|---|---|---|
| -- | Callout and @sec-try | Get readers to review the demo paper: how to do it, what is public, what will be moderated |
| 1 | @sec-intro | The problem (research outside journals has no review; journal review is losing trust), prior work, inspiration, contribution and roadmap |
| 2 | @sec-opr | Why openness helps, the design principles, and where the design sits in the open peer review literature |
| 3 | @sec-how | How reviews are written, stored and shown: architecture, one review per person, the banner, passage comments |
| 4 | @sec-scales | Why reviewers assess on descriptive scales rather than a score |
| 5 | @sec-identity | Signed and pseudonymous reviews, code of conduct, moderation |
| 6 | @sec-limits | What the extension does not yet solve, for reviewers to probe |

Rules that follow:

- **The demo paper is itself the demonstration.** Every feature described is
  live on the page, and the text asks readers to try it. Claims about
  behaviour must match the extension as deployed.
- **Problem before solution.** §1 states the problem and the contribution;
  it does not explain mechanisms. §2 gives the principles; §3--5 give the
  mechanisms that realise them.
- **Principles are the hinge.** Each principle in @sec-principles should be
  traceable to a mechanism in §3--5 and, where it falls short, to a
  limitation in §6.
- **Use the literature's terms.** §2 takes its principles from UNESCO's
  Recommendation on Open Science and positions the design with
  Ross-Hellauer's seven traits (@tbl-traits); NISO's elements are the
  reference for describing identity and published information
  (see [GLOSSARY.md](GLOSSARY.md)).

| UNESCO principle | Mechanism | Limitation |
|---|---|---|
| Transparency, scrutiny, critique and reproducibility | Public Discussions with competing interests; version and commit per review; paper rendered from public source | Reproducibility depends on the authors sharing data and code |
| Equality of opportunities | No cost; review from the page without an invitation | Needs a GitHub account |
| Responsibility, respect and accountability | Signed by default; code of conduct; hiding with a public reason | -- |
| Collaboration, participation and inclusion | Replies in the thread; pseudonymous reviews | Needs participants |
| Flexibility | Author-chosen scales; pseudonymous reviews optional | HTML output only |
| Sustainability | Open source; self-hostable service; reviews in the paper's own repository | The shared service is a dependency; authors can delete discussions; no independent archive |

## §1 sec-intro

**Intent:** Explain why open review for papers made with Quarto is needed,
and what this demo paper contributes.

- *Need:* a growing share of research is published outside journals
  (preprints, reports, vignettes, blogs) without review.
- *Declining trust:* reviewer shortage, AI in writing and reviewing; closed
  review cannot be checked by readers.
- *Prior work:* BMJ open identities (1999), post-publication review
  proposals, PREreview and Peer Community In (reviews kept apart from the
  paper), Distill (reviews as GitHub issues; closed 2021).
- *Inspiration:* Xie's WOMBAT 2017 keynote; papers as living documents.
- *Contribution:* quarto-opr, with attribution to the hackathon team.
- *Roadmap:* one clause per section.
- **Status (2026-12-11):** several citations are still TODO DOI comments.

## §2 sec-opr

**Intent:** Say why openness helps, what principles the design follows, and
how it maps onto the literature.

- Opening: open reviews become evidence readers can examine; reviewers are
  accountable, and their reviews attributed to them.
- @sec-principles: UNESCO's six guiding principles, each with how the
  extension applies it; then Xie's open, decentralised and reproducible
  goals as a separate list in the same format (bold labels).
- @sec-ppr: post-publication review; Perelman as precedent; no verdict
  without an editor; disagreement between reviewers.
- @tbl-traits: the seven traits.
- **Open:** the accountability and attribution claims rely on Ross-Hellauer's
  citation and need checking.

## §3 sec-how

**Intent:** Show the mechanism, at the level a reader needs to trust it.

- Architecture (@fig-architecture) and setup YAML.
- One review per person, tied to a version (@eq-state).
- The banner (@tbl-states).
- Passage comments and block identifiers.

## §4 sec-scales

**Intent:** Justify descriptive scales over scores.

- Independent scales with defined terms; defaults *soundness* and
  *contribution*, after eLife's assessments and the NIH simplified framework.
- This demo paper's three scales (@tbl-scales), including a custom one.
- Recommendation shown as advice only.

## §5 sec-identity

**Intent:** Balance accountability against reviewers' willingness.

- Signed by default; pseudonymous option with its guarantees and limits
  (not anonymous).
- Code of conduct, hiding with a visible reason.

## §6 sec-limits

**Intent:** State open problems plainly and invite reviewers to probe them.

- Authors control the repository; participation; GitHub barrier; HTML only;
  service dependency.

## Overall arc

Problem (§1) → principles and positioning (§2) → mechanisms (§3--5) →
what remains (§6), wrapped in an invitation to review the demo paper itself.
