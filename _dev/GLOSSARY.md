## Glossary {#sec-glossary}

Terms used in the demo paper, with the wording used by the open science and
open peer review literature. Where the literature offers a standard term, the
demo paper uses it. Terms that only exist in quarto-opr are listed last.
Main sources:

- **Ross-Hellauer (2017)**, "What is open peer review? A systematic review"
  (`@ross-hellauerWhatOpenPeer2017`): seven traits of open peer review,
  distilled from 122 definitions.
- **NISO (2023)**, ANSI/NISO Z39.106-2023 *Standard Terminology for Peer
  Review*: four elements of a review model, for journal articles. It uses US
  spelling ("anonymized"); the demo paper uses Australian spelling
  ("anonymised") in prose but the standard's terms otherwise.
  <https://www.niso.org/publications/z39106-2023-peerreview>
- **NASEM (2019)**, *Reproducibility and Replicability in Science*
  (National Academies). <https://doi.org/10.17226/25303>
- **UNESCO (2021)**, *Recommendation on Open Science*, Section III:
  four core values (paragraph 13) and six guiding principles (paragraph 14).
  The demo paper's principles (@sec-principles) are these six.
  <https://doi.org/10.54677/MNMH8546>
- **eLife's Publish, Review, Curate model** (2023): reviewed preprints,
  public reviews and eLife assessments.
  <https://elifesciences.org/inside-elife/e793d834/what-is-a-reviewed-preprint>

Citations listed here that are not in `references.yaml` still need to be
added through the Zotero picker before the paper uses them.

### Peer review and its outputs

**Peer review**
: Evaluation of a research work by experts in its field (peers) who are
independent of its authors. NISO's scope is *external* peer review, as opposed
to review by an editorial board or publisher staff. In the demo paper, peer
review is the whole process; a *review* is one reviewer's contribution to it.

**Reviewer** (also *referee*)
: A person who evaluates the work and reports on it. The demo paper uses
*reviewer* throughout and avoids *referee* except when quoting
(e.g. "8.1% of referees", @bravoEffectPublishingPeer2019).

**Review report** (also *reviewer report*)
: A reviewer's written evaluation of the work. NISO's "review reports" are the
full content of these reports. In quarto-opr a review report is a GitHub
Discussion containing the summary, the passage comments, the scale terms, the
recommendation and the competing-interests statement.

**Recommendation**
: A reviewer's advice to the editor on the decision (conventionally accept,
minor revision, major revision or reject). NISO describes interaction
"before [the] reviewer makes [a] recommendation to the editor". Without an
editor, quarto-opr shows the recommendation as advice to the authors, never
as the paper's status.

**Editorial decision**
: The editor's accept or reject decision, informed by the reviewers'
recommendations. NISO places the decision-making process out of its scope.
Post-publication review has no editorial decision, which is why the banner
reports reviews rather than a verdict.

**Closed peer review** (also *traditional peer review*)
: Review in which reports and reviewer identities are not published
(NISO: review information published is "none"). Typically single or double
anonymised. The demo paper uses "closed review" for this model.

**Open peer review (OPR)**
: An umbrella term for review models that open one or more parts of the
process. Ross-Hellauer found 122 definitions and reduced them to seven traits
(see "Traits of open peer review"). The literature treats it as a family of
models, so the demo paper says which traits it provides rather than claiming
openness in general.

**Transparent peer review**
: Publication of the review reports (and often the author responses) with the
article, with reviewer identities published only if the reviewers agree.
Commonly used by publishers (e.g. Nature, Wiley) for the subset of open peer
review that is open reports without open identities. NISO's equivalent is
"review reports" plus "reviewer identities (reviewer opt in)".

**Post-publication peer review (PPPR)**
: Review of a work after it has been made public, as opposed to before
publication as a condition of it. Includes review of preprints and of
versions of record. Distinct from NISO's *post-publication commenting*,
which is commenting on a journal's version of record on its platform.
quarto-opr provides post-publication peer review.

**Preprint**
: A version of a manuscript made public before, or without, journal peer
review (e.g. on arXiv). Ross-Hellauer's *open pre-review manuscripts* trait.

**Preprint review**
: Peer review of preprints, often by community platforms (e.g. PREreview,
Peer Community In) rather than journals. A form of post-publication peer
review.

**Publish, Review, Curate (PRC)**
: A publishing model in which a work is published first (as a preprint),
reviewed in public, and then curated (e.g. by an assessment or by a journal's
endorsement). eLife adopted it in 2023 and no longer makes an accept or reject
decision after review.

**Reviewed preprint**
: eLife's term for a preprint published together with its public reviews, an
eLife assessment and, where available, the authors' response.

**Public review**
: eLife's term for a reviewer's report published alongside a reviewed
preprint. Comments on strengths and limitations, and on whether the claims
are supported by the evidence.

**Author response** (also *rebuttal*)
: The authors' reply to the review reports. NISO's "author/editor
communication" includes decision letters and these responses. In quarto-opr,
authors reply in the review's discussion thread.

**Version of record (VoR)**
: The final, formally published version of an article. NISO's
post-publication commenting applies to the version of record. Papers made with
Quarto may have no single version of record, since they can be revised
indefinitely; quarto-opr instead ties each review to a version.

**Scholarly record**
: The permanent public record of research outputs and their evaluation.
Open reports make reviews part of a work's record.

### Traits of open peer review

The seven traits from Ross-Hellauer (2017), paraphrased. The demo paper's
@tbl-traits maps quarto-opr onto each.

**Open identities**
: Authors and reviewers know each other's identities.

**Open reports**
: Review reports are published alongside the work they review.

**Open participation**
: The wider community, not only invited experts, can contribute to the
review.

**Open interaction**
: Direct, reciprocal discussion between authors and reviewers, or between
reviewers, is allowed or encouraged.

**Open pre-review manuscripts**
: Manuscripts are made available (e.g. as preprints) before any formal review.

**Open final-version commenting**
: Review or commenting on the final (version of record) publication.

**Open platforms** (also *decoupled review*)
: Review is run by an organisation other than the venue that publishes the
work.

### Elements of a review model (NISO)

ANSI/NISO Z39.106-2023 describes any review model by four elements. These are
the standard terms for describing what a review model makes visible, and to
whom.

**Identity transparency**
: How visible participants' identities are to each other during review.
Four levels:
*all identities visible* (reviewer, author and editor all visible to each
other); *single anonymised* (reviewer hidden from author); *double
anonymised* (reviewer and author hidden from each other); *triple
anonymised* (also hidden from the decision-making editor). NISO replaced
"blind" with "anonymised" to avoid ableist terms, so the demo paper never
uses "blind".

**Reviewer interacts with**
: Whom the reviewer communicates with during review: the *editor*
(traditional, "independent review"), *other reviewers*, or the *authors*.

**Review information published**
: What is published about the review on the article page: *none*, *review
summaries*, *review reports* (optionally author or reviewer opt in), the
*submitted manuscript*, *author/editor communication*, *reviewer identities*
(optionally reviewer opt in), and *editor identities*.

**Post-publication commenting**
: Comments on the version of record on the publishing platform, either
*open* (to anybody, possibly requiring sign-in) or *on invitation*.
Third-party platforms (e.g. PubPeer) are excluded.

### Identity, interests and conduct

**Signed review**
: A review published under the reviewer's real identity. The common term for
a review with open identities and open reports. quarto-opr's default.

**Anonymous review**
: A review whose author cannot be identified by anyone, including the
platform. quarto-opr does not offer this (see *pseudonymous review*).

**Pseudonymous review**
: A review published under a stable pseudonym, whose real author is known to
the platform but not to readers or authors. quarto-opr's "protected" reviews
are pseudonymous: the service could identify the reviewer. "Protect my
identity" is the interface label, not a term the demo paper should use in
prose.

**Competing interests** (also *conflicts of interest*)
: Financial or non-financial relationships that could influence, or appear
to influence, a reviewer's judgement. COPE uses "competing interests";
ICMJE uses "conflicts of interest". The demo paper uses *competing interests*
and *competing-interests statement*.

**Code of conduct**
: The rules for reviewer behaviour that the authors link and reviewers
confirm before posting.

**Moderation**
: Hiding a review that breaks the code of conduct. In quarto-opr a hidden
review stays readable in the repository with the reason posted.

### Assessment

**Assessment**
: A structured judgement of a work on named dimensions, using a fixed
vocabulary of terms rather than a numeric score. In eLife, the *eLife
assessment* is a single consensus statement written by the editor and
reviewers. In quarto-opr each reviewer assesses the work separately, and the
banner never combines them.

**Significance** and **strength of evidence**
: eLife's two assessment dimensions. Significance uses terms such as
"landmark", "fundamental", "important", "valuable" and "useful". Strength of
evidence uses terms such as "exceptional", "compelling", "convincing",
"solid", "incomplete" and "inadequate". quarto-opr's default *contribution*
and *soundness* scales are analogues of these two dimensions, not copies.

**Scale**
: In quarto-opr, one assessment dimension: a single question answered by one
of three to six defined terms, best first, or "Not assessed".

**Term** (of a scale)
: One labelled answer on a scale, with a one-line definition shown on the
review form.

### Open science

**Open science**
: Practices that make research outputs and processes openly available,
reusable and open to scrutiny. UNESCO's 2021 Recommendation on Open Science
includes open access, open data, open source software and open engagement
with society.

**Open access (OA)**
: Research outputs that are free to read and reuse online. *Diamond open
access* is free to read and free to publish, with no fees for authors.
quarto-opr applies the diamond idea to review (free to review and free to
be reviewed) under *equality of opportunities*.

**Open source**
: Software whose source code is published under a licence that allows anyone
to use, study, change and share it. quarto-opr and its service are open
source.

**Reproducibility**
: Obtaining consistent results using the same input data, code, methods and
conditions of analysis (NASEM 2019). Computational: it concerns rerunning the
original analysis. Quarto papers support it because they are rendered from
source.

**Replicability**
: Obtaining consistent results across studies that collect new data to
answer the same question (NASEM 2019). Not something quarto-opr supports
directly. Never use as a synonym of reproducibility.

**Versioning**
: Keeping each published revision of a work as an identifiable version. A
*living document* (or *living article*) is a work that is revised after
publication with its versions kept. quarto-opr ties each review to the
version, commit and render date it refers to.

**Persistent identifier (PID)**
: A long-lasting reference to a digital object or person (e.g. a DOI for a
work or a review, an ORCID iD for a reviewer). quarto-opr does not yet
assign them (see the Limitations).

### Guiding principles of open science (UNESCO)

The six guiding principles of the UNESCO Recommendation on Open Science
(2021, paragraph 14), paraphrased. Headings are verbatim and are used as the
bold bullet labels in @sec-principles. Xie's (2017) goals of open,
decentralised and reproducible publishing follow as a separate list in the
same format.

**Transparency, scrutiny, critique and reproducibility**
: Openness at every stage of research, to strengthen its rigour and the
trust placed in it. In quarto-opr: open reports, version-linked reviews, and
papers rendered from public source.

**Equality of opportunities**
: Everyone, whatever their background, has an equal chance to access,
contribute to and benefit from open science. In quarto-opr: no cost and no
invitation. Limited by the need for a GitHub account.

**Responsibility, respect and accountability**
: Greater openness brings greater responsibility for everyone involved. In
quarto-opr: signed reviews by default, a code of conduct, and moderation
whose reasons are public.

**Collaboration, participation and inclusion**
: Collaboration across disciplines, places and groups, including people
outside the research community. In quarto-opr: open participation and open
interaction, with pseudonymous reviews for those deterred by signing.

**Flexibility**
: No single way of practising open science suits everyone. In quarto-opr:
authors choose the scales and whether pseudonymous reviews are allowed.

**Sustainability**
: Long-term practices, services and infrastructure, preferably not for
profit. In quarto-opr: open source software and a self-hostable service, with
reviews kept as GitHub Discussions that outlast the extension. Limited by the
authors' control of the repository and the lack of an independent archive.

### quarto-opr terms

**Review**
: One reviewer's GitHub Discussion for a paper. Each GitHub account gets one
review per paper, updated in place when revised.

**Passage comment**
: A comment attached to one block (paragraph, heading, table, figure,
equation or code block) of the paper. The literature's closest term is
*annotation* (e.g. Hypothes.is), but a passage comment is part of a review
rather than a standalone annotation.

**Block identifier**
: A hash of a block's text that anchors passage comments to it.

**Banner**
: The panel at the top of the page that reports who has reviewed which
version and how they assessed it.

**Banner state**
: One of *reviewed*, *stale*, *unreviewed* or *closed* (@eq-state), shown
with the labels in @tbl-states.

**Review index**
: The public list of a paper's reviews, served by the service, that the
banner reads.

**Service**
: The small stateless server that completes sign-in, serves the review index
and posts pseudonymous reviews.

---

## Glossary issues {#sec-glossary-issues}

### How this audit was conducted

The demo paper's terms were compared on 2026-12-11 against the sources above.
Line numbers refer to `index.qmd` at commit `94663f3` and will drift.

### Outstanding issues

None.

### Resolved

Fixed on 2026-12-11 (commits `4d886fa`..`94b813e`):

* "Accessible" principle renamed *Open participation*.
* "Open" principle renamed *Open reports*, naming open identities and open
  interaction in the bullet.
* @sec-ppr heading and first sentence use *post-publication peer review*.
* @sec-scales says an eLife assessment is one agreed statement, whereas
  quarto-opr keeps reviewers separate.
* @sec-identity uses *signed* and *pseudonymous review* instead of "named"
  and "protected"; "referees" became "reviewers". The interface label
  **Protect my identity** stays in the reviewing instructions only.

### Kept as is

**"Decentralised" is close to, but not the same as, "open platforms"**
Ross-Hellauer's *open platforms* (or *decoupled review*) means review run by
someone other than the publisher. "Decentralised" (Xie's term) means storage
in the paper's own repository rather than a central platform. The demo paper
lists it among Xie's goals and leaves "decoupled" for
@tbl-traits.

**Ad hoc principle names replaced by UNESCO's** (2026-12-11)
The earlier list (Free, Open participation, Open reports, Traceable,
Reproducible, Decentralised) mixed Ross-Hellauer traits with names that had no
source. It now uses UNESCO's six guiding principles, with Xie's three goals
listed separately. "Traceable" is no longer a principle; reviews linked to
versions are described as *versioning*.

**Reproducible matches NASEM**
Consistent with NASEM 2019. Never use "replicable" for the same idea.

### Additional terms to potentially add to the demo paper

* Transparent peer review: a useful contrast for @sec-opr, since many
  journals now publish reports without identities.
* Publish, Review, Curate: names the model that eLife, PREreview and
  Peer Community In share, and which quarto-opr serves without a curator.
* Identity transparency levels (NISO): could describe the pseudonymous
  option precisely (reviewer hidden from author and readers).
