-- Callout kinds for the book. The kind comes from the start of the callout's title,
-- so the manuscript stays plain Markdown: "Tip: ...", "Case study: ...". A title with
-- no known label gets the default kind. Each kind gets a color (theme.scss) and an
-- emoji in place of Quarto's icon. The convention is documented in the book
-- repository's AGENTS.md ("Callouts").

local kinds = {
  { label = "The lesson:",        kind = "lesson",  emoji = "🎯" },
  { label = "Case study:",        kind = "case",    emoji = "📖" },
  { label = "Sam's practice:",    kind = "client",  emoji = "💼" },
  { label = "Tip:",               kind = "tip",     emoji = "💡" },
  { label = "Note:",              kind = "note",    emoji = "📝" },
  { label = "Warning:",           kind = "warning", emoji = "⚠️" },
}
local default = { kind = "default", emoji = "📌" }

local function classify(title)
  local text = title and pandoc.utils.stringify(title) or ""
  -- Pandoc turns a straight apostrophe into a curly one; compare the straight form.
  text = text:gsub("\u{2019}", "'")
  for _, k in ipairs(kinds) do
    if text:sub(1, #k.label):lower() == k.label:lower() then
      return k
    end
  end
  return default
end

return {
  {
    Callout = function(el)
      local k = classify(el.title)
      el.icon = false
      local emoji = pandoc.Span({ pandoc.Str(k.emoji) }, { class = "callout-emoji", ["aria-hidden"] = "true" })
      -- Titles are plain text, so rebuild them as inlines with the emoji in front.
      local text = el.title and pandoc.utils.stringify(el.title) or ""
      local title = pandoc.Inlines({ emoji, pandoc.Space() })
      local parsed = pandoc.read(text, "markdown").blocks[1]
      if parsed then
        title:extend(parsed.content)
      end
      el.title = title
      -- Tag the callout itself so the stylesheet can color it by kind.
      if not el.attr then
        el.attr = pandoc.Attr()
      end
      el.attr.classes:insert("callout-kind")
      el.attr.classes:insert("callout-kind-" .. k.kind)
      return el
    end,
  },
}
