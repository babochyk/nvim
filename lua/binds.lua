local map = vim.keymap.set
local function feed(keystr)
	local keys = vim.keycode(keystr)
	vim.api.nvim_feedkeys(keys, "n", false)
end

-- oO
map("n", "O", function()
	local count = vim.v.count1
	for _ = 1, count do
		feed("<Esc>O")
	end
end, { remap = true })
map("n", "o", function()
	local count = vim.v.count1
	for _ = 1, count do
		feed("<Esc>o")
	end
end, { remap = true })

-- CTRL-L -> comma
map("n", ",", "<C-l>", { remap = true })

-- yank cursor stays in place
vim.keymap.set("x", "y", "ygv<Esc>")

-- clone
map("n", "<C-k>", function()
	local curpos = vim.api.nvim_win_get_cursor(0)
	vim.cmd("normal! yyP")
	vim.api.nvim_win_set_cursor(0, curpos)
end)
map("n", "<C-j>", function()
	local curpos = vim.api.nvim_win_get_cursor(0)
	curpos[1] = curpos[1] + 1
	vim.cmd("normal! yyp")
	vim.api.nvim_win_set_cursor(0, curpos)
end)

-- terminal qol
map("t", "<Esc>", "<C-\\><C-n>")
map("n", "<leader>t<CR>", ":te<CR>")

-- vertical line movement
map("n", "<A-j>", ":m .+1<CR>==")
map("n", "<A-k>", ":m .-2<CR>==")
map("v", "<A-j>", ":m '>+1<CR>gv=gv")
map("v", "<A-k>", ":m '<-2<CR>gv=gv")

-- "formatting"
map("n", "<leader>f", "=", { remap = true })
map("v", "<leader>f", "=", { remap = true })

-- horizontal line movement qol
map("v", "<", "<gv")
map("v", ">", ">gv")

-- center C-d and C-u
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- center n and N
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- substitute
map("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
map("n", "<leader>S", [[:s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]])
map("v", "<leader>s", function()
	local opts1 = { prompt = "Query substitute: ", scope = "buffer" }
	vim.ui.input(opts1, function(word1)
		if word1 ~= nil then
			local opts2 = { prompt = string.format("Query substitute %s with: ", word1), scope = "buffer" }
			vim.ui.input(opts2, function(word2)
				if word2 ~= nil then
					local keys = string.format(":s/%s/%s/gI", word1, word2)
					feed(keys)
				end
			end)
		end
	end)
end)

-- undo tree
map("n", "<leader>u", function()
	vim.cmd.packadd("nvim.undotree")
	require("undotree").open()
end)

-- netrw
map("n", "<leader>e", function()
	vim.cmd.packadd("netrw")
	vim.cmd.Ex(".")
end)

-- tabpages
map("n", "<leader>tn", ":tabnew<CR>")
map("n", "<leader>th", ":tabnext -1<CR>")
map("n", "<leader>tl", ":tabnext<CR>")
map("n", "<leader>tq", ":tabclose<CR>")
map("n", "<leader>tQ", ":tabonly<CR>")
map("n", "<leader>tt", ":tabnew<CR>:te<CR>")

-- windows
map("n", "<leader>w", "<C-w>", { remap = true })
map("n", "<leader>wtv", "<C-w>v:te<CR>")
map("n", "<leader>wts", "<C-w>s:te<CR>")
map("n", "<leader>wev", "<C-w>v:e .<CR>")
map("n", "<leader>wes", "<C-w>s:e .<CR>")
map("n", "<leader>wQ", ":only<CR>")

-- window resizing
map("n", "<C-w>>", "<C-w>2><C-w>", { remap = true })
map("n", "<C-w><", "<C-w>2<<C-w>", { remap = true })
map("n", "<C-w>+", "<C-w>2+<C-w>", { remap = true })
map("n", "<C-w>_", "<C-w>2-<C-w>", { remap = true })

-- lsp
local buf = vim.lsp.buf
map("n", "gD", buf.declaration)
map("n", "K", buf.hover)
map("n", "<leader>F", buf.format)
map("v", "<leader>F", buf.format)
map("n", "<leader>a", buf.code_action)
map("n", "<leader>r", buf.rename)

-- compile mode
map("n", "<leader>cc", ":Compile<CR>");
map("n", "<leader>c]", ":NextError<CR>");
map("n", "<leader>c[", ":PrevError<CR>");
map("n", "<leader>cq", require("compile-mode").close_buffer);
