# Narrative map

Section-by-section map of what the paper's argument needs to do. See
also [STYLE.md](STYLE.md) for the prose voice, [GLOSSARY.md](GLOSSARY.md) for
terms, and [NUGGETS.md](NUGGETS.md) for the ideas the sections carry.

Written 2026-12-11 from `index.qmd` at commit `94663f3`; section table and
§§2--6 updated 2026-12-12 to the current structure.

## Section identities

Each section has one purpose. Content that belongs to a later section does not
appear earlier, and vice versa. An idea is explained once; other sections
point to it with a cross-reference.

| § | Section | Purpose |
|---|---|---|
| 1 | Callout and @sec-try | Get readers to review the paper: how to do it, what is public, what will be moderated (this paper's moderation is special because it is also a demo) |
| 2 | @sec-intro | The problem, prior work, inspiration, contribution and roadmap. Repetition with the abstract is fine; no structural changes |
| 3 | @sec-opr | Why openness helps, the traits table, Xie's goals and UNESCO's principles, each with its mechanism, post-publication review and F1000Research |
| 4 | @sec-system | How readers, reviewers and authors use the extension |
| 5 | @sec-design | How it is built: rendering, storage, the service, the browser script, anchoring |
| 6 | @sec-discussion | Opening paragraphs on the contribution, then Incentives (@sec-incentives), Limitations (@sec-limits) and Future work (@sec-future), each in short paragraphs |
| 7 | @sec-conclusion | Two paragraphs with conviction: contrasts free-form journal reports and accept or reject recommendations with comments on passages, shared scales and requests shown separately, then the value to readers, reviewers and authors; ends with an invitation to review this paper (@sec-try) |

Rules that follow:

- **The paper is itself the demonstration.** Every feature described is
  live on the page, and the text asks readers to try it. Claims about
  behaviour must match the extension as deployed.
- **Problem before solution.** §2 states the problem and the contribution;
  it does not explain mechanisms. §3 gives the principles; §4--5 give the
  mechanisms that realise them.
- **Principles are the hinge.** Each UNESCO principle in @sec-principles
  should be traceable to a mechanism in §4--5 and, where it falls short, to a
  paragraph in @sec-limits. The discussion does not repeat the principles.
- **Use the literature's terms.** §3 takes its principles from UNESCO's
  Recommendation on Open Science and positions the design with
  Ross-Hellauer's seven traits (@tbl-traits); NISO's elements are the
  reference for describing identity and published information
  (see [GLOSSARY.md](GLOSSARY.md)).

| UNESCO principle | Mechanism | Limitation |
|---|---|---|
| Transparency, scrutiny, critique and reproducibility | Public Discussions with competing interests; version and commit per review; paper rendered from public source | Expertise not shown; competing interests self-declared; reproducibility depends on the authors sharing data and code |
| Equality of opportunities | No cost; review from the page without an invitation | Needs a GitHub account |
| Responsibility, respect and accountability | Signed by default; code of conduct; hiding with a public reason | Authors moderate their own reviews and can delete them |
| Collaboration, participation and inclusion | Replies in the thread; pseudonymous reviews | Needs participants; little credit for reviewers |
| Flexibility | Author-chosen scales; pseudonymous reviews optional | HTML output only |
| Sustainability | Open source; self-hostable service; reviews in the paper's own repository | The shared service is a dependency |

## §2 sec-intro

**Intent:** Explain why open review for papers made with Quarto is needed,
and what this paper contributes.

- *Need:* a growing share of research is published outside journals
  (preprints, reports, vignettes, blogs) without review.
- *Declining trust:* reviewer shortage, AI in writing and reviewing; closed
  review cannot be checked by readers.
- *Prior work:* BMJ open identities (1999), post-publication review
  proposals, PREreview and Peer Community In (reviews kept apart from the
  paper), Distill (reviews as GitHub issues; closed 2021).
- *Inspiration:* Xie's WOMBAT 2017 keynote; reviews alongside papers as code is alongside writing; own struggles as reviewer and editor; giscus.
- *Contribution:* quarto-opr, with attribution to the hackathon team.
- *Roadmap:* one clause per section.
- **Status (2026-12-11):** several citations are still TODO DOI comments.

## §3 sec-opr

- Opening: open reviews become evidence readers can examine; @tbl-traits
  positions the design with Ross-Hellauer's seven traits.
- @sec-principles: Xie's three goals and UNESCO's six principles as lists,
  each saying how the extension applies it.
- @sec-ppr: post-publication review; Perelman as precedent; F1000Research as
  the closest publisher model; no verdict without an editor.

## §4 sec-system and §5 sec-design

- §4 follows readers (banner, sidebar), reviewers (form, scales, identity,
  submitting) and authors (setup, scales, versions, moderation).
- §5 gives only the mechanism behind §4's features and points back for the
  reasons: rendering, storage on GitHub (giscus, JOSS, rOpenSci), the service,
  the browser script with @eq-state, anchoring.

## §6 sec-discussion

- Opening paragraphs (no heading) on the contribution, then three subsections
  of short paragraphs, no lists, so that general commentary, limitations and
  planned work can be told apart.
- Opening paragraphs: what the design achieves against Xie's goals (open and
  decentralised met; reproducible only in part, via the *openness* scale), how it
  differs from preprint review platforms (reviews follow versions). No claims
  about uptake; reproducibility
  caveat lives in @sec-limits.
- @sec-incentives: commentary on open review in general, not the tool:
  incentives (duty and reciprocity, the lost editor's invitation, PubMed
  Commons), credit (ORCID and Web of Science records for closed review;
  open review offers readable, citable reviews) versus pseudonymity, and how
  community platforms restore the invitation. Ends on the problem: the
  extension adds to the spread of reviews. The federated listing itself is
  proposed only in @sec-future.
- @sec-limits: problems and open questions only, each idea in one place:
  deletion (moderation itself is in @sec-moderation); thresholds (the only
  place thresholds are discussed); dependence on GitHub accounts and the
  shared service (details in @sec-service); reviewer expertise; HTML only and
  use outside Quarto; reproducing results. Lack of invitation and credit is
  not repeated here, it lives in @sec-incentives.
- @sec-future: a two-sentence opening naming federation as the main
  direction. One federation paragraph (feeds, shared index, COAR Notify or
  DocMaps to Sciety, trace of deleted reviews); expertise (ORCID, plus
  persistent pseudonyms once the index exists, cross-ref @sec-incentives);
  authors' part (invitations and point-by-point responses); a web component;
  running code in the browser. Each paragraph states its purpose; motivation
  already given in @sec-incentives is cross-referenced, not restated.
- No promises about future versions of this paper.

## §7 sec-conclusion

- Two paragraphs (the journal contrast, then the value to readers, reviewers
  and authors), no summary of the contribution (the Discussion opening does
  that). Celebrates reading and writing reviews on the page rather than
  hedging about uptake, and ends with an invitation to review this paper,
  closing the loop with @sec-try.

## Overall arc

Problem (§2) → principles and positioning (§3) → use and mechanisms (§4--5) →
evaluation against the principles and what remains (§6) → invitation to review (§7), wrapped in an invitation to review the paper itself.
