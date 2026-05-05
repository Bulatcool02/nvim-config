require("nvchad.configs.lspconfig").defaults()

local servers = {
  -- web
  "html",
  "cssls",
  "ts_ls", -- JavaScript / TypeScript
  "volar", -- Vue

  -- backend / general purpose
  "pyright", -- Python
  "gopls",   -- Go
}

vim.lsp.enable(servers)

-- Java — jdtls с поддержкой Lombok
local lombok_path = vim.fn.expand("$APPDATA/lombok/lombok.jar")

vim.lsp.config("jdtls", {
  cmd = {
    "jdtls",
    "--jvm-arg=-javaagent:" .. lombok_path,
    "--jvm-arg=-Xbootclasspath/a:" .. lombok_path,
    "--jvm-arg=-Xmx2G",
  },
})

vim.lsp.enable("jdtls")
