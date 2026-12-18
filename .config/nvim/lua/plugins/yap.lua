return {
  {
    url = "https://git.boers.email/martijn/yap.git",
    name = "yap",
    lazy = false,
    build = "mkdir -p ~/.local/bin && CGO_ENABLED=0 go build -o ~/.local/bin/yap ./agent",
    config = function()
      require("harness").setup()
      vim.keymap.set({ "n", "v" }, "<C-M-x>", "<cmd>Yap<cr>", { desc = "Start Yap session" })
      vim.keymap.set({ "n", "v" }, "<D-M-x>", "<cmd>Yap<cr>", { desc = "Start Yap session" })
    end,
  },
  -- Keep Yap's <!-- yap:* --> tool & thinking markers visible in render-markdown.nvim
  {
    "MeanderingProgrammer/render-markdown.nvim",
    optional = true,
    opts = {
      html = {
        comment = { conceal = false },
      },
    },
  },
}
