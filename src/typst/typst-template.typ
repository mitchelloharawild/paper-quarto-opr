// A modern academic layout for the PDF: a serif text face for reading,
// sans-serif headings and furniture, a left-aligned title block with the
// metadata a reader needs to cite the paper, and running heads.

#let accent = rgb("#1f4e79")
#let muted = rgb("#5b6672")
#let rule-color = rgb("#d5dbe1")
#let tint = rgb("#f4f6f8")
#let ink = rgb("#1b2733")
// Must match the headings and monospace families in _brand.yml; the
// callouts and code-file boxes below are drawn outside article().
#let ui-font = ("Source Sans 3",)

// Plain text of content, keeping smart quotes (content-to-string drops them).
#let plain(c) = {
  if type(c) == str { c }
  else if c == none { "" }
  else if c.func() == smartquote { if c.double { "”" } else { "’" } }
  else if c.has("text") { c.text }
  else if c.has("children") { c.children.map(plain).join("") }
  else if c.has("body") { plain(c.body) }
  else if c == [ ] { " " }
  else { "" }
}

// Callouts: a tinted panel with a coloured rule, titled in the sans face.
#let callout(body: [], title: "Callout", background_color: rgb("#dddddd"),
             icon: none, icon_color: black, body_background_color: white) = {
  block(breakable: false, width: 100%, fill: background_color,
    stroke: (left: 2.5pt + icon_color), radius: 3pt,
    inset: (x: 13pt, y: 11pt), above: 1.3em, below: 1.3em, {
      text(font: ui-font, size: 0.9em, weight: 600, fill: ink,
        [#if icon != none [#text(icon_color, icon)#h(0.4em)]#title])
      if body != [] {
        v(0.15em)
        set text(size: 0.95em)
        body
      }
    })
}

// A short file shown in place, headed by its file name (src/code-filename.lua).
#let codefile(name, body) = {
  block(width: 100%, stroke: 0.4pt + rule-color, radius: 3pt, clip: true,
    above: 1em, below: 1em, {
      block(width: 100%, fill: rgb("#e9edf1"), inset: (x: 8pt, y: 5pt),
        below: 0pt, text(font: ("Source Code Pro",), size: 8pt, fill: muted, name))
      show raw.where(block: true): set block(stroke: none, radius: 0pt,
                                              above: 0pt, below: 0pt)
      body
    })
}

#let article(
  title: none,
  short-title: none,
  authors: (),
  date: none,
  version: none,
  url: none,
  source: none,
  license: none,
  abstract: none,
  abstract-title: "Abstract",
  keywords: (),
  lang: "en",
  region: "AU",
  font: ("Source Serif 4",),
  heading-family: ("Source Sans 3",),
  codefont: ("Source Code Pro",),
  fontsize: 10.5pt,
  sectionnumbering: none,
  doc,
) = {
  let sans = heading-family
  let url-str = if url != none { plain(url) } else { none }
  let names = authors.map(a => plain(a.name))
  let byline = if names.len() > 0 {
    let family = names.map(n => n.split(" ").last())
    if family.len() > 2 { family.first() + " et al." } else { family.join(" and ") }
  }
  let running = if short-title != none { short-title } else { title }

  set document(title: title, keywords: keywords)
  set document(author: names) if names.len() > 0

  set page(
    margin: (x: 2.4cm, top: 2.6cm, bottom: 2.4cm),
    header: context {
      if counter(page).get().first() > 1 {
        set text(font: sans, size: 8pt, fill: muted)
        grid(columns: (1fr, auto), align: (left, right), running, byline)
        v(-4pt)
        line(length: 100%, stroke: 0.4pt + rule-color)
      }
    },
    footer: context {
      set text(font: sans, size: 8pt, fill: muted)
      align(center, counter(page).display())
    },
  )

  set text(font: font, size: fontsize, lang: lang, region: region,
           hyphenate: true)
  set par(justify: true, leading: 0.68em, spacing: 1.05em)
  show raw: set text(font: codefont, size: 1.1em)  // of Typst's 0.8em default
  show raw.where(block: true): set block(fill: tint, stroke: 0.4pt + rule-color,
                                          inset: 8pt, radius: 3pt, width: 100%)
  show table: set text(font: sans, size: 0.86em)
  show table: set par(justify: false)

  set heading(numbering: sectionnumbering)
  show heading: set text(font: sans, weight: 600, fill: ink)
  show heading: set par(justify: false)
  show heading.where(level: 1): it => block(above: 1.9em, below: 0.9em,
    text(size: 1.3em, it))
  show heading.where(level: 2): it => block(above: 1.5em, below: 0.75em,
    text(size: 1.1em, it))
  show heading.where(level: 3): it => block(above: 1.3em, below: 0.6em,
    text(size: 1em, it))
  show heading.where(level: 4): it => block(above: 1.2em, below: 0.6em,
    text(size: 0.95em, style: "italic", weight: 500, it))

  show figure.caption: it => {
    set text(font: sans, size: 0.84em)
    set par(justify: false, leading: 0.6em)
    block(width: 100%, align(left, [#text(weight: 600, it.supplement + [ ] + context it.counter.display(it.numbering))#it.separator#it.body]))
  }
  show link: set text(fill: accent)
  show ref: set text(fill: accent)
  show footnote.entry: set text(size: 0.85em)

  // Title block
  {
    set par(justify: false)
    let eyebrow = ("Preprint",)
    if version != none { eyebrow.push([Version #version]) }
    if date != none { eyebrow.push(date) }
    text(font: sans, size: 8.5pt, weight: 600, fill: rgb("#0f766e"),
         tracking: 0.06em, upper(eyebrow.join([ · ])))
    v(0.6em)
    block(text(font: sans, size: 21pt, weight: 600, fill: ink, title))
    v(0.8em)
    for a in authors {
      block(spacing: 0.5em, {
        text(font: sans, size: 11pt, weight: 600, a.name)
        if a.at("orcid", default: none) != none {
          h(0.35em)
          link("https://orcid.org/" + a.orcid,
            box(baseline: 12%, circle(radius: 0.42em, fill: rgb("#a6ce39"),
              inset: 0pt, align(center + horizon,
                text(font: sans, size: 6pt, weight: 700, fill: white, "iD")))))
        }
        for aff in a.affiliations {
          linebreak()
          text(font: sans, size: 9pt, fill: muted, aff)
        }
      })
    }
    v(1.1em)
    if abstract != none {
      block(width: 100%, fill: tint, inset: (x: 14pt, y: 12pt), radius: 3pt,
        stroke: (left: 2.5pt + accent), {
          text(font: sans, size: 8.5pt, weight: 600, tracking: 0.06em,
               fill: accent, upper(abstract-title))
          v(0.2em)
          set text(size: 0.95em)
          set par(justify: true)
          abstract
          if keywords.len() > 0 {
            v(0.4em)
            text(font: sans, size: 8.5pt, [#text(weight: 600)[Keywords:] #keywords.join(", ")])
          }
        })
    }
    {
      set text(font: sans, size: 8pt, fill: muted)
      let meta = ()
      let bare(u) = u.replace(regex("^https?://"), "")
      if url-str != none { meta.push(box[Interactive version: #link(url-str, bare(url-str))]) }
      if source != none { meta.push(box[Source: #link(plain(source), bare(plain(source)))]) }
      if license != none {
        meta.push(box[Licence: #link(plain(license.url), license.text)])
      }
      if meta.len() > 0 { v(0.3em); meta.join(h(0.6em) + [·] + h(0.6em)) }
    }
    v(1.4em)
  }

  doc
}

#set table(inset: 6pt, stroke: none)
