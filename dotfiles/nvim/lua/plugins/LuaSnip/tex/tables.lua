local ls = require("luasnip")
local s, t, i, f, d = ls.snippet, ls.text_node, ls.insert_node, ls.function_node, ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta

local function table_body(_, parent)
    local rows = tonumber(parent.captures[1])
    local cols = tonumber(parent.captures[2])
    local nodes, idx = {}, 1

    for r=1, rows do
        for c=1, cols do
            table.insert(nodes, i(idx))
            idx = idx+ 1
            if c < cols then
                table.insert(nodes, t(" & "))
            end
        end
        if r< rows then
            table.insert(nodes, t({ " \\\\ \\hline", ""}))
        else
            table.insert(nodes, t(" \\\\"))
        end
    end

    return require("luasnip").snippet_node(nil, nodes)
end
return {
    s({ trig= "tab(%d+)x(%d+)", regTrig = true, wordTrig = false, snippetType = "snippet"},
    fmta(
        [[
            \begin{tabular}{<>}
                \hline
                <>
                \hline
            \end{tabular}
        ]],
        {
            f(function(_, snip)
                return "|" .. string.rep("c|", tonumber(snip.captures[2]))
            end),
            d(1, table_body),
        }
    )
),
}
