return{
	"L3MON4D3/LuaSnip",
	-- follow latest release.
	version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
	-- install jsregexp (optional!).
	build = "make install_jsregexp",
    config = function()
        local ls = require("luasnip")

        -- 1. Configuration for smoother tab-stops
        ls.config.set_config({
          history = true,
          updateevents = "TextChanged,TextChangedI",
        })

        require("plugins.snippets.cpp") -- points to cpp template file
        require("plugins.snippets.java") -- points to java template file
    end
}
