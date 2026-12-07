local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

local diagnostic_float_opts = {
  focus = false,
  scope = "line",
  border = "none",
  source = "if_many",
  header = "",
  prefix = "",
}
-- :lsp restart (restarts all attached lsp servers)
-- grt — Jump to type definition (vim.lsp.buf.type_definition())
-- gri — Jump to implementation (vim.lsp.buf.implementation())
-- grr — List references (vim.lsp.buf.references())
-- grn — Rename symbol (vim.lsp.buf.rename())
-- gra — Show code actions (vim.lsp.buf.code_action(), Normal & Visual mode)
-- grx — Run CodeLens (vim.lsp.codelens.run())
-- gO — List document symbols (vim.lsp.buf.document_symbol())
-- CTRL-S — Show signature help (vim.lsp.buf.signature_help(), Insert mode)
-- K — Show hover documentation (vim.lsp.buf.hover())
-- CTRL-] — Jump to definition (via tagfunc when an LSP server

-- general
-- keymap("n", "<leader>w", "<cmd>w<cr>", { desc = "Save file" })
-- keymap("n", "<leader>e", "<cmd>Ex<cr>", { desc = "Open File Tree" })
-- keymap("n", "<leader>il", "<cmd>edit $MYVIMRC<cr>", { desc = "Edit init.lua" })

-- search
keymap("n", "<leader>nh", "<cmd>nohlsearch<cr>", {
  desc = "Clear search highlights",
})

-- splits
keymap("n", "<leader>sh", "<cmd>split<cr>", {
  desc = "Horizontal split",
})

keymap("n", "<leader>sv", "<cmd>vsplit<cr>", {
  desc = "Vertical split",
})

keymap("n", "<leader>sx", "<cmd>close<cr>", {
  desc = "Close current split",
})

-- <C-w>c -> :close current split
-- <C-w>o  :on close all splits but keep the current
-- split navigation
-- keymap("n", "<leader>h", "<C-w>h", { desc = "Move to left split" })
-- keymap("n", "<leader>j", "<C-w>j", { desc = "Move to bottom split" })
-- keymap("n", "<leader>k", "<C-w>k", { desc = "Move to top split" })
-- keymap("n", "<leader>l", "<C-w>l", { desc = "Move to right split" })

-- buffer navigation
-- keymap("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", {
--   desc = "Next buffer",
-- })
--
-- keymap("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", {
--   desc = "Previous buffer",
-- })

keymap("n", "<S-l>", "<cmd>bn<cr>", {
  desc = "Next buffer",
})

keymap("n", "<S-h>", "<cmd>bp<cr>", {
  desc = "Previous buffer",
})

keymap("n", "<leader>q", "<cmd>bdelete<cr>", {
  desc = "Close buffer",
})

-- scrolling
keymap("n", "<C-d>", "<C-d>zz", opts)
keymap("n", "<C-u>", "<C-u>zz", opts)

-- visual mode: move selected lines
keymap("v", "J", ":m '>+1<cr>gv=gv", {
  desc = "Move line down",
})

keymap("v", "K", ":m '<-2<cr>gv=gv", {
  desc = "Move line up",
})

-- LSP diagnostics
keymap("n", "<leader>cd", function()
  vim.diagnostic.open_float(nil, {
    focus = false,
    scope = "line",
    border = "none",
    source = "if_many",
    header = "",
    prefix = "",
  })
end, { desc = "Show line diagnostics" })

-- Next diagnostic + show details
keymap("n", "]d", function()
  vim.diagnostic.jump({
    count = 1,
    on_jump = function()
      vim.diagnostic.open_float(nil, diagnostic_float_opts)
    end,
  })
end, { desc = "Next diagnostic" })

keymap("n", "[d", function()
  vim.diagnostic.jump({
    count = -1,
    on_jump = function()
      vim.diagnostic.open_float(nil, diagnostic_float_opts)
    end,
  })
end, { desc = "Previous diagnostic" })

keymap("n", "<leader>cl", function()
  vim.diagnostic.setloclist()
end, { desc = "Diagnostic location list" })

-- LSP hover
keymap("n", "K", function()
  vim.lsp.buf.hover({
    border = "none",
    close_events = {
      "CursorMoved",
      "BufLeave",
      "WinLeave",
    },
  })
end, { desc = "LSP hover" })

-- Oil file explorer
keymap("n", "<leader>e", "<cmd>Oil<cr>", {
  desc = "Open parent directory",
})
-- Next Git hunk + preview
keymap("n", "]g", function()
  require("gitsigns").nav_hunk("next", {
    preview = true,
  })
end, { desc = "Next Git hunk" })

-- Previous Git hunk + preview
keymap("n", "[g", function()
  require("gitsigns").nav_hunk("prev", {
    preview = true,
  })
end, { desc = "Previous Git hunk" })


-- formatting
keymap("n", "<leader>pf", function()
  require("conform").format({
    async = true,
    lsp_format = "fallback",
  })
end, { desc = "Format current file" })
-- Preview current Git hunk
keymap("n", "<leader>cg", function()
  require("gitsigns").preview_hunk()
end, { desc = "Preview Git hunk" })

-- Open terminal in bottom split
vim.keymap.set("n", "<leader>tt", function()
  vim.cmd("botright 12split | terminal")
  vim.cmd("startinsert")
end, { desc = "Open terminal" })
