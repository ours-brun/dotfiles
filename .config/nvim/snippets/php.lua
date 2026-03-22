local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

-- Debug function snippet
return {
  s("debug", {
    t("debug($"),
    i(1, "object"),
    t(", "),
    i(2, "true"),
    t(");"),
  }),
}
