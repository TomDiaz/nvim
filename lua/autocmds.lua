require "nvchad.autocmds"

-- nvdash sin botones: sus mapeos j/k/flechas crashean (key_lines vacío).
-- Se reemplazan por <Nop>; si hay botones se deja la navegación original.
vim.api.nvim_create_autocmd("FileType", {
  pattern = "nvdash",
  callback = function(ev)
    if #(require("nvchad.nvdash").key_lines or {}) == 0 then
      for _, k in ipairs { "j", "k", "<Down>", "<Up>", "<CR>" } do
        vim.keymap.set("n", k, "<Nop>", { buffer = ev.buf, nowait = true })
      end
    end
  end,
})

-- Crea las carpetas que falten al guardar un archivo nuevo (evita E212).
-- Se ignoran buffers que no son archivos locales (oil://, fugitive://, scp://, etc.).
vim.api.nvim_create_autocmd("BufWritePre", {
  callback = function(ev)
    if ev.match:match "^%w%w+:[\\/][\\/]" then
      return
    end
    local dir = vim.fs.dirname(vim.fn.fnamemodify(ev.file, ":p"))
    if dir and vim.fn.isdirectory(dir) == 0 then
      vim.fn.mkdir(dir, "p")
    end
  end,
})
