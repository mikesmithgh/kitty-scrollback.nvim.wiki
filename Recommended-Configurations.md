Recommended configurations for other plugins that may be impacted by kitty-scrollback.nvim.

## [barbar.nvim](https://github.com/romgrk/barbar.nvim)

```lua
require('barbar').setup({
  auto_hide = vim.env.KITTY_SCROLLBACK_NVIM == 'true' and 1 or -1,
  exclude_ft = { 'kitty-scrollback' },
})
```