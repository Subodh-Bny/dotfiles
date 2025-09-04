return {
  -- Tailwind CSS IntelliSense
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tailwindcss = {
          filetypes = {
            "html",
            "css",
            "scss",
            "javascript",
            "javascriptreact",
            "typescript",
            "typescriptreact",
            "vue",
            "svelte",
            "astro",
          },
          settings = {
            tailwindCSS = {
              experimental = {
                classRegex = {
                  "tw`([^`]*)", -- tw`...`
                  "tw='([^']*)", -- <div tw='...' />
                  'tw={"([^"}]*)"', -- <div tw={"..."} />
                  "tw\\.\\w+`([^`]*)", -- tw.xxx`...`
                  "tw\\(.*?\\)`([^`]*)", -- tw(Component)`...`
                },
              },
            },
          },
        },
      },
    },
  },

  -- Enhanced colorizer with Tailwind support
  {
    "NvChad/nvim-colorizer.lua",
    event = { "BufReadPre", "BufNewFile" },
    config = function()
      require("colorizer").setup({
        filetypes = {
          "css",
          "scss",
          "html",
          "javascript",
          "javascriptreact",
          "typescript",
          "typescriptreact",
          "vue",
          "svelte",
          "astro",
        },
        user_default_options = {
          tailwind = true, -- Enable tailwind colors
          mode = "background",
          css = true,
          css_fn = true,
        },
      })
    end,
  },
}
