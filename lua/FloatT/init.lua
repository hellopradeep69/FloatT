vim.keymap.set("t", "<esc><esc>", "<c-\\><c-n>")
-- tj did it
local state = {
	floating = {
		buf = -1,
		win = -1,
	},
}

local function create_float(opts)
	opts = opts or {}
	local width = opts.width or math.floor(vim.o.columns * 0.8)
	local height = opts.height or math.floor(vim.o.lines * 0.8)

	-- calculate the position
	local col = math.floor((vim.o.columns - width) / 2)
	local row = math.floor((vim.o.lines - height) / 2)

	-- create buffer stuff
	local buf = nil
	if vim.api.nvim_buf_is_valid(opts.buf) then
		buf = opts.buf
	else
		buf = vim.api.nvim_create_buf(false, true)
	end

	-- Define window config
	local win_c = {
		relative = "editor",
		width = width,
		height = height,
		col = col,
		row = row,
		style = "minimal",
		-- damn i am proud of myself cuz i used norm
	}

	local win = vim.api.nvim_open_win(buf, true, win_c)

	return { buf = buf, win = win }
end

local toggle_term = function()
	if not vim.api.nvim_win_is_valid(state.floating.win) then
		state.floating = create_float({ buf = state.floating.buf })
		if vim.bo[state.floating.buf].buftype ~= "terminal" then
			vim.cmd.term()
			vim.cmd("startinsert")
		end
	-- print(vim.inspect(state.floating))  -- print out win and buf stuff
	else
		vim.api.nvim_win_hide(state.floating.win)
	end
end
-- example usage
-- create a float term
vim.api.nvim_create_user_command("Float", toggle_term, {})
-- i did it my big brain
vim.keymap.set({ "n", "t" }, "<space>tt", toggle_term, { desc = "Toggle terminal" })
