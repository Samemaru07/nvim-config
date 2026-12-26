local notify = require("core.keymaps.notify")

notify.setup()
require("core.keymaps.editing").setup()
require("core.keymaps.ui").setup()
require("core.keymaps.lsp").setup()
require("core.keymaps.terminal").setup()
