-- Da formato visual a las páginas de ejercicios y homeworks (solo HTML):
-- cada ejercicio en una caja, etiquetas de "Ampliación" y de tiempo,
-- y botones para los enlaces de descarga.
local stringify = pandoc.utils.stringify

local function es_html()
  return quarto.doc.is_format("html") and not quarto.doc.is_format("revealjs")
end

local function es_ejercicio(b)
  return b.t == "Para" and b.content[1] and b.content[1].t == "Strong"
    and stringify(b.content[1]):match("^%d+%.") ~= nil
end

local function cierra_caja(b)
  if b.t == "Header" or b.t == "HorizontalRule" then return true end
  if b.t == "Div" and b.classes:includes("nav-paginas") then return true end
  if b.t == "BlockQuote" then
    local s = stringify(b)
    return s:match("Moodle") ~= nil or s:match("^Antes de la clase") ~= nil
  end
  return false
end

function Emph(e)
  if not es_html() then return nil end
  if stringify(e) == "(Ampliación)" then
    return pandoc.Span({pandoc.Str("Ampliación")}, {class = "badge-ampliacion"})
  end
end

function Link(l)
  if not es_html() then return nil end
  if l.attributes["download"] ~= nil or l.target:match("%.zip$") then
    l.classes:insert("btn-descarga")
    return l
  end
end

function Para(p)
  if not es_html() then return nil end
  if #p.content >= 1 and p.content[1].t == "Emph" then
    local s = stringify(p)
    local min = s:match("^Tiempo orientativo en clase: (%d+) minutos")
    if min then
      return pandoc.RawBlock("html",
        '<div class="badge-tiempo"><i class="bi bi-clock"></i>' .. min .. ' minutos en clase</div>')
    end
  end
end

function Pandoc(doc)
  if not es_html() then return nil end
  local out, caja = {}, nil
  local function cerrar()
    if caja then out[#out + 1] = caja; caja = nil end
  end
  for _, b in ipairs(doc.blocks) do
    if es_ejercicio(b) then
      cerrar()
      local cls = {"ejercicio"}
      if stringify(b):match("Ampliación") then cls[#cls + 1] = "ampliacion" end
      caja = pandoc.Div({b}, pandoc.Attr("", cls))
    elseif caja and not cierra_caja(b) then
      caja.content:insert(b)
    else
      cerrar()
      out[#out + 1] = b
    end
  end
  cerrar()
  doc.blocks = out
  return doc
end
