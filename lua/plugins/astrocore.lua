-- if true then return {} end -- WARN: REMOVE THIS LINE TO ACTIVATE THIS FILE

-- AstroCore provides a central place to modify mappings, vim options, autocommands, and more!
-- Configuration documentation can be found with `:h astrocore`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    -- Configure core features of AstroNvim
    features = {
      large_buf = { size = 1024 * 256, lines = 10000 }, -- set global limits for large files for disabling features like treesitter
      autopairs = true, -- enable autopairs at start
      cmp = true, -- enable completion at start
      diagnostics = { virtual_text = true, virtual_lines = false }, -- diagnostic settings on startup
      highlighturl = true, -- highlight URLs at start
      notifications = true, -- enable notifications at start
    },
    -- Diagnostics configuration (for vim.diagnostics.config({...})) when diagnostics are on
    diagnostics = {
      virtual_text = true,
      underline = true,
    },
    -- passed to `vim.filetype.add`
    filetypes = {
      -- see `:h vim.filetype.add` for usage
      extension = {
        foo = "fooscript",
      },
      filename = {
        [".foorc"] = "fooscript",
      },
      pattern = {
        [".*/etc/foo/.*"] = "fooscript",
      },
    },
    -- vim options can be configured here
    options = {
      opt = { -- vim.opt.<key>
        relativenumber = true, -- sets vim.opt.relativenumber
        number = true, -- sets vim.opt.number
        spell = false, -- sets vim.opt.spell
        signcolumn = "yes", -- sets vim.opt.signcolumn to yes
        wrap = false, -- sets vim.opt.wrap
      },
      g = { -- vim.g.<key>
        -- configure global vim variables (vim.g)
        -- NOTE: `mapleader` and `maplocalleader` must be set in the AstroNvim opts or before `lazy.setup`
        -- This can be found in the `lua/lazy_setup.lua` file
      },
    },
    -- Mappings can be configured through AstroCore as well.
    -- NOTE: keycodes follow the casing in the vimdocs. For example, `<Leader>` must be capitalized
    mappings = {
      -- first key is the mode
      n = {
        -- Custom keymaps based on keybords.md
        -- Buffer navigation using gt/gT instead of ]b/[b
        ["gt"] = { function() require("astrocore.buffer").nav(vim.v.count1) end, desc = "Next buffer" },
        ["gT"] = { function() require("astrocore.buffer").nav(-vim.v.count1) end, desc = "Previous buffer" },
        
        -- Disable default buffer navigation
        ["]b"] = false,
        ["[b"] = false,
        
        -- Terminal toggle with Leader+t (horizontal split)
        ["<Leader>t"] = { "<cmd>ToggleTerm size=15 direction=horizontal<cr>", desc = "Toggle terminal horizontal split" },
        
        -- File and string search with Ctrl shortcuts  
        ["<C-e>"] = { function() vim.cmd("normal ,ff") end, desc = "Search files" },
        ["<C-f>"] = { function() vim.ui.input({prompt = "Search: "}, function(input) if input then vim.cmd("vimgrep /" .. input .. "/j **") vim.cmd("copen") end end) end, desc = "Search string" },

        -- Keep existing buffer close functionality
        ["<Leader>bd"] = {
          function()
            require("astroui.status.heirline").buffer_picker(
              function(bufnr) require("astrocore.buffer").close(bufnr) end
            )
          end,
          desc = "Close buffer from tabline",
        },
      },
      -- Terminal mode mappings
      t = {
        -- Terminal window navigation
        ["<C-h>"] = { "<cmd>wincmd h<cr>", desc = "Move to left window from terminal" },
        ["<C-j>"] = { "<cmd>wincmd j<cr>", desc = "Move to bottom window from terminal" },
        ["<C-k>"] = { "<cmd>wincmd k<cr>", desc = "Move to top window from terminal" },
        ["<C-l>"] = { "<cmd>wincmd l<cr>", desc = "Move to right window from terminal" },
        -- Exit terminal mode
        ["<Esc>"] = { "<C-\\><C-n>", desc = "Exit terminal mode" },
        -- Toggle terminal from terminal mode
        ["<Leader>t"] = { "<cmd>ToggleTerm<cr>", desc = "Toggle terminal" },
      },
    },
  },
}
