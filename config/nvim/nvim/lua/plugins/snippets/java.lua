local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node

ls.add_snippets("java", {
  s("javatemplate", {
    -- Boilerplate java code
    t({ "import java.util.Scanner;", "", "public class ",}),
    f(function()
        return vim.fn.expand("%:t:r")
    end,{}),
    t({ "{", "    ",}),
    t({ "public static void main(String[] args){", "        ",}),
    t({ "Scanner io = new Scanner(System.in);", "        "}),
    i(0, "System.out.println(\"Hello World\");"),   -- Final cursor stop [0] (inside main)
    t({ "", "        io.close();", "    }" }),
    t({ "", "}" }),
  }),
})
