// Passes the paper's metadata to the article() function in
// typst-template.typ. Fonts and colours come from _brand.yml.
#show: doc => article(
$if(title)$
  title: [$title$],
$endif$
$if(shorttitle)$
  short-title: [$shorttitle$],
$endif$
$if(by-author)$
  authors: (
$for(by-author)$
    (
      name: [$it.name.literal$],
$if(it.orcid)$
      orcid: "$it.orcid$",
$endif$
      affiliations: ($for(it.affiliations)$[$if(it.department)$$it.department$, $endif$$it.name$],$endfor$),
    ),
$endfor$
  ),
$endif$
$if(date)$
  date: [$date$],
$endif$
$if(version)$
  version: [$version$],
$endif$
$if(source-url)$
  source: [$source-url$],
$endif$
$if(citation.url)$
  url: [$citation.url$],
$endif$
$if(license.text)$
  license: (text: [$license.text$], url: [$license.url$]),
$endif$
$if(lang)$
  lang: "$lang$",
$endif$
$if(region)$
  region: "$region$",
$endif$
$if(abstract)$
  abstract: [$abstract$],
  abstract-title: "$labels.abstract$",
$endif$
$if(keywords)$
  keywords: ($for(keywords)$"$keywords$",$endfor$),
$endif$
$if(brand.typography.base.family)$
  font: $brand.typography.base.family$,
$endif$
$if(brand.typography.headings.family)$
  heading-family: $brand.typography.headings.family$,
$endif$
$if(brand.typography.monospace.family)$
  codefont: $brand.typography.monospace.family$,
$endif$
$if(fontsize)$
  fontsize: $fontsize$,
$endif$
$if(section-numbering)$
  sectionnumbering: "$section-numbering$",
$endif$
  doc,
)
