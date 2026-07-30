-- Options are set here (LazyVim defaults are already sensible)
-- See :help vim.opt

-- Over SSH, force OSC 52 so yanks reach the local clipboard (e.g. Termius on
-- iPad). Guarded so local nvim keeps using pbcopy (tmux can hide $SSH_TTY).
if vim.env.SSH_TTY or vim.env.SSH_CONNECTION then
  local osc52 = require("vim.ui.clipboard.osc52")
  vim.g.clipboard = {
    name = "OSC 52",
    copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
    paste = { ["+"] = osc52.paste("+"), ["*"] = osc52.paste("*") },
  }
end
