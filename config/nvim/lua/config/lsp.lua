-- Behaviour shared by all language servers. Which servers run is decided in default.nix, and
-- settings for a single server go in after/lsp/<name>.lua.

vim.lsp.config("*", {
  capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { spacing = 3, source = "if_many" },
  float = { border = "rounded", source = true },
  jump = {
    on_jump = function(diagnostic, buf)
      if diagnostic then
        vim.diagnostic.open_float({ bufnr = buf, scope = "cursor", focus = false })
      end
    end,
  },
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "E",
      [vim.diagnostic.severity.WARN] = "W",
      [vim.diagnostic.severity.INFO] = "I",
      [vim.diagnostic.severity.HINT] = "H",
    },
  },
})

vim.keymap.set("n", "<leader>ci", "<cmd>checkhealth vim.lsp<CR>", { desc = "LSP info" })

local highlight_group = vim.api.nvim_create_augroup("lsp_highlight", { clear = true })

vim.api.nvim_create_autocmd("LspAttach", {
  desc = "Set up LSP mappings for the buffer",
  group = vim.api.nvim_create_augroup("lsp_attach", { clear = true }),
  callback = function(args)
    local buf = args.buf
    local client = assert(vim.lsp.get_client_by_id(args.data.client_id))

    local function map(lhs, rhs, desc)
      -- nowait: otherwise `gr` pauses, because Neovim has its own grn, gra, grr... mappings.
      vim.keymap.set("n", lhs, rhs, { buffer = buf, nowait = true, desc = desc })
    end

    map("gd", vim.lsp.buf.definition, "Go to definition")
    map("gD", vim.lsp.buf.declaration, "Go to declaration")
    map("gi", vim.lsp.buf.implementation, "Go to implementation")
    map("gr", vim.lsp.buf.references, "Find references")
    map("K", function()
      vim.lsp.buf.hover({ border = "rounded" })
    end, "Hover documentation")
    map("<leader>rn", vim.lsp.buf.rename, "Rename symbol")
    map("<leader>ca", vim.lsp.buf.code_action, "Code action")
    map("<leader>ls", function()
      vim.lsp.buf.signature_help({ border = "rounded" })
    end, "Signature help")
    map("<leader>lf", function()
      vim.lsp.buf.format({ async = true })
    end, "Format buffer")

    if client:supports_method("textDocument/inlayHint") then
      map("<leader>lh", function()
        local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = buf })
        vim.lsp.inlay_hint.enable(not enabled, { bufnr = buf })
      end, "Toggle inlay hints")
    end

    -- Highlight other uses of the symbol under the cursor.
    if client:supports_method("textDocument/documentHighlight") then
      vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = buf })
      vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
        group = highlight_group,
        buffer = buf,
        callback = vim.lsp.buf.document_highlight,
      })
      vim.api.nvim_create_autocmd({ "CursorMoved", "CursorMovedI" }, {
        group = highlight_group,
        buffer = buf,
        callback = vim.lsp.buf.clear_references,
      })
    end
  end,
})

vim.api.nvim_create_autocmd("LspDetach", {
  desc = "Stop highlighting symbols when a server goes away",
  group = vim.api.nvim_create_augroup("lsp_detach", { clear = true }),
  callback = function(args)
    vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = args.buf })
  end,
})
