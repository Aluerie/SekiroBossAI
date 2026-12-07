--[[
Pandoc filter for the Google Docs export of the Sekiro notes.

Expects a .docx pre-processed by import_gdoc.py, where
  * coloured text runs carry a character style named "SkC <hex>",
  * shaded table cells start with a marker "⟦bg:<hex>⟧".

Produces:
  * <span class="c-NAME"> for palette colours, <span style="color:#hex"> otherwise,
  * <mark> for highlighted text,
  * table cells with style="--bg:#hex", written as HTML tables,
  * images with a pixel width, marked "banner" when they are the 8in-wide tab cover images.
]]

-- Filled in by import_gdoc.py: hex -> class name suffix.
local PALETTE = {}
for hex, name in (os.getenv("SK_PALETTE") or ""):gmatch("(%x+)=([%w-]+)") do
  PALETTE[hex:lower()] = name
end

local function inches_to_px(value)
  local n = value and tonumber(value:match("^([%d.]+)in$"))
  return n and math.floor(n * 96 + 0.5) or nil
end

function Div(el)
  if el.attributes["custom-style"] then
    return el.content
  end
end

function Span(el)
  local style = el.attributes["custom-style"]
  if style then
    local hex = style:match("^SkC (%x+)$")
    if not hex then
      return el.content
    end
    hex = hex:lower()
    if PALETTE[hex] then
      return pandoc.Span(el.content, pandoc.Attr("", { "c-" .. PALETTE[hex] }))
    end
    return pandoc.Span(el.content, pandoc.Attr("", {}, { style = "color:#" .. hex }))
  end
  if el.classes:includes("mark") then
    local out = pandoc.Inlines({ pandoc.RawInline("html", "<mark>") })
    out:extend(el.content)
    out:insert(pandoc.RawInline("html", "</mark>"))
    return out
  end
end

-- Google Docs underlines every link; drop that underline.
function Underline(el)
  local has_link = false
  for _, inline in ipairs(el.content) do
    if inline.t == "Link" then
      has_link = true
    end
  end
  if has_link then
    return el.content
  end
end

-- Underlines inside links come from the same Google Docs habit.
function Link(el)
  el.content = el.content:walk({ Underline = function(u) return u.content end })
  return el
end

function Image(img)
  local width = inches_to_px(img.attributes.width)
  local height = img.attributes.height
  local classes = {}
  local height_px = inches_to_px(height)
  if width == 768 and height_px and math.abs(height_px - 213) <= 2 then  -- 8in x 2.22in covers
    classes = { "banner" }
  end
  local attrs = {}
  if width then
    attrs.width = tostring(width)
  else
    attrs.width = "600"
  end
  -- Markdown output drops classes, so banners are also marked by this exact height.
  if #classes > 0 then
    attrs.height = "213"
  end
  return pandoc.Image(img.caption, img.src, "", pandoc.Attr("", classes, attrs))
end

local function take_cell_fill(cell)
  local hex = nil
  local done = false
  local div = pandoc.walk_block(pandoc.Div(cell.contents), {
    Str = function(s)
      if done then
        return nil
      end
      local h, rest = s.text:match("^⟦bg:(%x+)⟧(.*)$")
      if h then
        done = true
        hex = h:lower()
        if rest == "" then
          return {}
        end
        return pandoc.Str(rest)
      end
    end,
  })
  cell.contents = div.content
  if hex then
    cell.attributes.style = "--bg:#" .. hex
  end
  return hex ~= nil
end

function Table(tbl)
  tbl.attr.attributes["custom-style"] = nil
  -- Google Docs exports every row as a header row; treat them as body rows.
  local body_rows = 0
  for _, body in ipairs(tbl.bodies) do
    body_rows = body_rows + #body.body
  end
  if body_rows == 0 and #tbl.head.rows > 0 then
    if #tbl.bodies == 0 then
      tbl.bodies = { pandoc.TableBody({}, 0, {}, {}) }
    end
    tbl.bodies[1].body = tbl.head.rows
    tbl.head.rows = {}
  end

  -- Drop the helper rows import_gdoc.py adds so Pandoc sees every column.
  local function is_grid_row(row)
    local first = row.cells[1]
    return first and pandoc.utils.stringify(first.contents) == "⟦grid⟧"
  end
  local function without_grid_rows(list)
    local kept = pandoc.List()
    for _, row in ipairs(list) do
      if not is_grid_row(row) then
        kept:insert(row)
      end
    end
    return kept
  end
  tbl.head.rows = without_grid_rows(tbl.head.rows)
  for _, body in ipairs(tbl.bodies) do
    body.head = without_grid_rows(body.head)
    body.body = without_grid_rows(body.body)
  end

  local filled = false
  local function rows(list)
    for _, row in ipairs(list) do
      for _, cell in ipairs(row.cells) do
        if take_cell_fill(cell) then
          filled = true
        end
      end
    end
  end
  rows(tbl.head.rows)
  for _, body in ipairs(tbl.bodies) do
    rows(body.head)
    rows(body.body)
  end
  rows(tbl.foot.rows)

  -- Always write tables as HTML: Google Docs tables rarely fit Markdown tables,
  -- and cell colours only survive in HTML.
  local html = pandoc.write(pandoc.Pandoc({ tbl }), "html", { wrap_text = "none" })
  return pandoc.RawBlock("html", html)
end
