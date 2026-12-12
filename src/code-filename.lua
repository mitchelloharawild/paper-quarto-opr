-- Set a code block that has a filename as a box headed by its file name, in
-- place, for the PDF.
--
-- Quarto's LaTeX turns such a block into a numbered "Listing" float, which
-- suits a long program referred to by number. The files in this paper are a
-- few lines the text walks through, so they stay where the text puts them,
-- labelled the way the HTML labels them.

if not quarto.doc.is_format("latex") then return {} end

quarto.doc.include_text("in-header", [[
\tcbuselibrary{skins}
\newtcolorbox{codefile}[1]{enhanced, colback=shadecolor, colframe=black!15,
  colbacktitle=black!6, coltitle=black!75, fonttitle=\small\ttfamily,
  title={\detokenize{#1}}, boxrule=0.4pt, arc=2pt, titlerule=0.4pt,
  left=0pt, right=0pt, top=0pt, bottom=0pt, before skip=\medskipamount,
  after={\par\vspace{\medskipamount}}}
]])

function CodeBlock(cb)
  local file = cb.attributes.filename
  if not file then return nil end
  cb.attributes.filename = nil
  return {
    pandoc.RawBlock("latex", "\\begin{codefile}{" .. file .. "}"),
    cb,
    pandoc.RawBlock("latex", "\\end{codefile}"),
  }
end
