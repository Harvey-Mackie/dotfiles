local jdk17 = "/opt/homebrew/opt/openjdk@17/libexec/openjdk.jdk/Contents/Home"

return {
  -- Disabled while using intellij-lsp.nvim to avoid conflicting with jdtls
  -- { "nvim-java/nvim-java" },
  {
    "JetBrains/intellij-lsp.nvim",
    dependencies = { "mfussenegger/nvim-dap" },
    opts = {
      accept_eula = true,
      region = "europe",
      data_sharing = "none",
      default_sdk = vim.uv.fs_stat(jdk17) and jdk17 or nil,
    },
  },
}
