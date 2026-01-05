local function apply()
	local set = vim.api.nvim_set_hl

	-- Make identifiers more separated
	set(0, "@variable", { link = "Identifier" })
	set(0, "@variable.builtin", { link = "Special" })
	set(0, "@parameter", { link = "DiagnosticHint" }) -- params stand out
	set(0, "@property", { link = "Directory" }) -- fields/properties stand out

	-- Functions / calls
	set(0, "@function", { link = "Function" })
	set(0, "@function.call", { link = "Function" })
	set(0, "@method", { link = "Function" })
	set(0, "@method.call", { link = "Function" })

	-- Types
	set(0, "@type", { link = "Type" })
	set(0, "@type.builtin", { link = "Type" })

	-- Keywords / constants
	set(0, "@keyword", { link = "Keyword" })
	set(0, "@constant", { link = "Constant" })
	set(0, "@constant.builtin", { link = "Constant" })

	-- Extra captures that help a LOT in Go/TS/Lua
	set(0, "@namespace", { link = "Include" })
	set(0, "@field", { link = "@property" })
	set(0, "@type.definition", { link = "Typedef" })
	set(0, "@constructor", { link = "Type" })
end

apply()

vim.api.nvim_create_autocmd("ColorScheme", {
	callback = apply,
})
