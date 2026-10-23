-- Every page has an English version at <path> and a Catalan one at ca/<path>.
-- Add hreflang links so Google pairs them (English is the default).
local site = "https://joelardiaca.github.io/"

local function url(path)
  return site .. (path:gsub("index%.html$", ""))
end

function Meta(meta)
  if not (quarto.project and quarto.project.directory) then
    return
  end
  local rel = pandoc.path.make_relative(quarto.doc.input_file, quarto.project.directory)
  rel = rel:gsub("\\", "/"):gsub("%.qmd$", ".html")
  local en = rel:gsub("^ca/", "")
  quarto.doc.include_text("in-header", string.format(
    '<link rel="alternate" hreflang="en" href="%s">\n' ..
    '<link rel="alternate" hreflang="ca" href="%s">\n' ..
    '<link rel="alternate" hreflang="x-default" href="%s">',
    url(en), url("ca/" .. en), url(en)))
end
