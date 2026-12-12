-- Offer the paper's own citation in several formats, in the HTML appendix.
--
-- Quarto's appendix shows a BibTeX entry (turned off here with
-- appendix-cite-as: display) and the formatted reference. This builds one CSL
-- item from the same front matter Quarto uses (title, author, date, version
-- and citation.*), writes it as BibTeX, BibLaTeX and CSL-JSON with pandoc's
-- own writers, and as CSL-YAML and RIS by hand, which pandoc cannot write in
-- the form reference managers expect. cite-formats.js moves the buttons under
-- the formatted reference, where each opens one format to copy or download.

if not quarto.doc.is_format("html") then return {} end

local stringify = pandoc.utils.stringify

local function str(v)
  if v == nil then return nil end
  local s = stringify(v)
  if s == "" then return nil end
  return s
end

-- Quarto normalises `author` into `authors` before this runs; accept either.
local function authors(meta)
  local list = meta.authors or meta.author
  if list == nil then return {} end
  if pandoc.utils.type(list) ~= "List" then list = { list } end
  local out = {}
  for _, a in ipairs(list) do
    local name = type(a) == "table" and a.name or nil
    if name and (name.family or name.given) then
      out[#out + 1] = { family = str(name.family), given = str(name.given) }
    else
      local literal = str(name and name.literal or name or a)
      if literal then out[#out + 1] = { literal = literal } end
    end
  end
  return out
end

local function date_parts(v)
  local s = str(v)
  local y, m, d = (s or ""):match("^(%d%d%d%d)%-?(%d?%d?)%-?(%d?%d?)")
  if not y then return nil end
  local parts = { tonumber(y) }
  if m ~= "" then parts[2] = tonumber(m) end
  if d ~= "" and m ~= "" then parts[3] = tonumber(d) end
  return parts
end

-- citation.* fields copied as they are, under their CSL names
local PASSTHROUGH = {
  doi = "DOI", ["container-title"] = "container-title", publisher = "publisher",
  ["publisher-place"] = "publisher-place", volume = "volume", issue = "issue",
  page = "page", genre = "genre", number = "number", isbn = "ISBN", issn = "ISSN",
}

local function csl_item(meta)
  local cit = type(meta.citation) == "table" and meta.citation or {}
  local item = {
    id = str(cit.id) or "citation",
    type = str(cit.type) or "article",
    title = str(cit.title) or str(meta.title),
    author = authors(meta),
    URL = str(cit.url) or str(meta["site-url"]),
    version = str(cit.version) or str(meta.version),
    language = str(meta.lang),
  }
  local parts = date_parts(cit.issued) or date_parts(meta.date)
  if parts then item.issued = { ["date-parts"] = { parts } } end
  for key, csl in pairs(PASSTHROUGH) do
    item[csl] = str(cit[key]) or str(cit[csl])
  end
  return item
end

-- CSL-YAML, laid out as Zotero's Better BibTeX writes it (as references.yaml is)
local YAML_WORDS = { ["true"] = 1, ["false"] = 1, yes = 1, no = 1, on = 1, off = 1, null = 1, ["~"] = 1 }

local function yaml_scalar(v)
  if type(v) == "number" then return tostring(math.tointeger(v) or v) end
  local plain = v ~= "" and not v:match("^[%s%-%?:,%[%]{}#&%*!|>'\"%%@`]")
    and not v:match("%s$") and not v:find(": ", 1, true) and not v:find(" #", 1, true)
    and not v:match(":$") and not v:find("\n", 1, true)
    and not tonumber(v) and not YAML_WORDS[v:lower()]
  if plain then return v end
  return "'" .. v:gsub("'", "''") .. "'"
end

local function sorted_keys(t)
  local keys = {}
  for k in pairs(t) do keys[#keys + 1] = k end
  -- id first, then alphabetical ignoring case, as Better BibTeX does
  table.sort(keys, function(a, b)
    if a == "id" or b == "id" then return a == "id" end
    return a:lower() < b:lower()
  end)
  return keys
end

local function csl_yaml(item)
  local lines = { "references:" }
  local first = true
  for _, k in ipairs(sorted_keys(item)) do
    local v = item[k]
    local lead = first and "- " or "  "
    first = false
    if k == "author" then
      lines[#lines + 1] = lead .. "author:"
      for _, a in ipairs(v) do
        local sub = true
        for _, ak in ipairs(sorted_keys(a)) do
          lines[#lines + 1] = (sub and "    - " or "      ") .. ak .. ": " .. yaml_scalar(a[ak])
          sub = false
        end
      end
    elseif k == "issued" then
      local p = v["date-parts"][1]
      lines[#lines + 1] = lead .. "issued:"
      local names = { "year", "month", "day" }
      for i, n in ipairs(p) do
        lines[#lines + 1] = (i == 1 and "    - " or "      ") .. names[i] .. ": " .. yaml_scalar(n)
      end
    else
      lines[#lines + 1] = lead .. k .. ": " .. yaml_scalar(v)
    end
  end
  return table.concat(lines, "\n") .. "\n"
end

-- RIS, which pandoc has no writer for
local RIS_TYPES = {
  article = "ELEC", webpage = "ELEC", ["post-weblog"] = "BLOG", ["article-journal"] = "JOUR",
  ["article-magazine"] = "MGZN", ["article-newspaper"] = "NEWS", book = "BOOK",
  chapter = "CHAP", ["paper-conference"] = "CPAPER", report = "RPRT", thesis = "THES",
  manuscript = "UNPB", software = "COMP", dataset = "DATA", speech = "SLIDE",
}

local function ris(item)
  local lines = {}
  local function add(tag, v) if v then lines[#lines + 1] = tag .. "  - " .. v end end
  add("TY", RIS_TYPES[item.type] or "GEN")
  for _, a in ipairs(item.author) do
    add("AU", a.literal or (a.given and (a.family .. ", " .. a.given) or a.family))
  end
  add("TI", item.title)
  add("T2", item["container-title"])
  local p = item.issued and item.issued["date-parts"][1]
  if p then
    add("PY", tostring(p[1]))
    add("DA", string.format("%04d/%s/%s/", p[1],
      p[2] and string.format("%02d", p[2]) or "", p[3] and string.format("%02d", p[3]) or ""))
  end
  add("VL", item.volume)
  add("IS", item.issue)
  add("SP", item.page)
  add("PB", item.publisher)
  add("CY", item["publisher-place"])
  add("SN", item.ISBN or item.ISSN)
  add("DO", item.DOI)
  add("UR", item.URL)
  add("LA", item.language)
  lines[#lines + 1] = "ER  - "
  return table.concat(lines, "\n") .. "\n"
end

local function escape_html(s)
  return (s:gsub("&", "&amp;"):gsub("<", "&lt;"):gsub(">", "&gt;"):gsub('"', "&quot;"))
end

function Meta(meta)
  local item = csl_item(meta)
  -- Read the item back with pandoc, so its writers see a parsed reference.
  local doc = pandoc.read(pandoc.json.encode({ item }), "csljson")
  local formats = {
    { key = "bibtex", label = "BibTeX", ext = ".bib", mime = "application/x-bibtex",
      text = pandoc.write(doc, "bibtex") },
    { key = "biblatex", label = "BibLaTeX", ext = "-biblatex.bib", mime = "application/x-bibtex",
      text = pandoc.write(doc, "biblatex") },
    { key = "csljson", label = "CSL-JSON", ext = ".json", mime = "application/vnd.citationstyles.csl+json",
      text = pandoc.write(doc, "csljson") },
    { key = "cslyaml", label = "CSL-YAML", ext = ".yaml", mime = "application/yaml",
      text = csl_yaml(item) },
    { key = "ris", label = "RIS", ext = ".ris", mime = "application/x-research-info-systems",
      text = ris(item) },
  }

  local buttons, panels = {}, {}
  for _, f in ipairs(formats) do
    local id = "cite-format-" .. f.key
    local file = item.id .. f.ext
    buttons[#buttons + 1] = string.format(
      '<button type="button" class="cite-formats-toggle" aria-expanded="false" aria-controls="%s">%s</button>',
      id, f.label)
    panels[#panels + 1] = string.format([[
<div class="cite-formats-panel" id="%s" role="region" aria-label="%s citation" hidden>
<div class="cite-formats-head"><a class="cite-formats-file" download="%s" data-mime="%s" title="Download %s">%s</a><button type="button" class="cite-formats-copy" aria-label="Copy %s citation">Copy</button><span class="cite-formats-status visually-hidden" role="status"></span></div>
<pre class="cite-formats-text" tabindex="0"><code>%s</code></pre>
</div>]], id, f.label, escape_html(file), f.mime, escape_html(file), escape_html(file),
      f.label, escape_html(f.text:gsub("\n+$", "")))
  end

  quarto.doc.add_html_dependency({
    name = "cite-formats",
    version = "1.0.0",
    scripts = { { path = "cite-formats.js", afterBody = true } },
    stylesheets = { "cite-formats.css" },
  })
  quarto.doc.include_text("after-body", string.format([[
<div class="cite-formats" hidden>
<div class="cite-formats-bar" role="group" aria-label="Citation formats"><span class="cite-formats-label">Copy as</span>%s</div>
%s
</div>]], table.concat(buttons, ""), table.concat(panels, "\n")))
  return nil
end
