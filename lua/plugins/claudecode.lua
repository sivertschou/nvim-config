-- Tweaks on top of the LazyVim `ai.claudecode` extra (imported in config/lazy.lua).
-- <leader>ac toggles a floating Claude Code panel. Hiding it keeps the session
-- running; exiting Claude itself (Ctrl+C twice, or /exit) ends it.
return {
  "coder/claudecode.nvim",
  keys = {
    -- Ctrl+, opens it from a normal buffer too, so one key both opens and hides it
    { "<C-,>", "<cmd>ClaudeCodeFocus<cr>", desc = "Claude Code", mode = { "n", "x" } },
  },
  opts = {
    terminal = {
      provider = "snacks", -- "auto" would open a Ghostty pane instead of a float
      snacks_win_opts = {
        position = "float",
        width = 0.9,
        height = 0.9,
        wo = { winhighlight = "NormalFloat:Normal" }, -- match the lazygit panel
        keys = {
          -- <leader> can't be used while typing in the terminal, so hide with Ctrl+, instead
          claude_hide = {
            "<C-,>",
            function(self)
              self:hide()
            end,
            mode = "t",
            desc = "Hide Claude",
          },
        },
      },
    },
  },
}
