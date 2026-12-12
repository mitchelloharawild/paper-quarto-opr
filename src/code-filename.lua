-- Set a code block that has a filename as a box headed by its file name, in
-- place, for the PDF.
--
-- Quarto turns such a block into a numbered "Listing" float, which suits a
-- long program referred to by number. The files in this paper are a few lines
-- the text walks through, so they stay where the text puts them, labelled the
-- way the HTML labels them. codefile() is defined in
-- src/typst/typst-template.typ. Runs before Quarto's own filters (at: pre-ast),
-- which would otherwise make the Listing first.

if not quarto.doc.is_format("typst") then return {} end

function CodeBlock(cb)
  local file = cb.attributes.filename
  if not file then return nil end
  cb.attributes.filename = nil
  return {
    pandoc.RawBlock("typst", "#codefile(" .. string.format("%q", file) .. ")["),
    cb,
    pandoc.RawBlock("typst", "]"),
  }
end
