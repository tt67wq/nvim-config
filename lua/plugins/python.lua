-- Auto-detect .venv relative to project root, set for LSP and Neovim Python provider
local function find_venv_python()
  local root = vim.fs.root(0, { "pyproject.toml", "setup.py", "setup.cfg", "Pipfile", ".git" })
  if not root then
    root = vim.fn.getcwd()
  end

  local venvs = { ".venv", "venv", ".env" }
  for _, name in ipairs(venvs) do
    local venv = root .. "/" .. name
    if vim.fn.isdirectory(venv) == 1 then
      local python = venv .. "/bin/python"
      if vim.fn.executable(python) == 1 then
        return python
      end
    end
  end

  -- fallback: activated virtualenv outside the project root
  local env_venv = os.getenv("VIRTUAL_ENV")
  if env_venv then
    local python = env_venv .. "/bin/python"
    if vim.fn.executable(python) == 1 then
      return python
    end
  end

  return nil
end

local python = find_venv_python()
if python then
  vim.g.python3_host_prog = python
end

return {
  "neovim/nvim-lspconfig",
  opts = {
    servers = {
      pyright = {
        settings = {
          python = {
            pythonPath = python,
            analysis = {
              autoSearchPaths = true,
              useLibraryCodeForTypes = true,
              diagnosticMode = "openFilesOnly",
            },
          },
        },
      },
    },
  },
}
