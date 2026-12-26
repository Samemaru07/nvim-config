local M = {}

local project_root_markers = { ".git", "lua", "package.json", "Makefile", "Cargo.toml", "go.mod", "pyproject.toml" }
local python_root_markers = {
	"pyproject.toml",
	"setup.py",
	"setup.cfg",
	"requirements.txt",
	"Pipfile",
	"pyrightconfig.json",
	".git",
}

function M.find_project_root(path)
	return vim.fs.root(path, project_root_markers)
end

function M.find_python_root(path)
	return vim.fs.root(path, python_root_markers)
end

return M
