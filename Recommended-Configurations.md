Recommended configurations for other plugins that may be impacted by kitty-scrollback.nvim.

## [barbar.nvim](https://github.com/romgrk/barbar.nvim)

Hide kitty-scrollback.nvim buffers in the tabline.

```lua
require('barbar').setup({
  auto_hide = vim.env.KITTY_SCROLLBACK_NVIM == 'true' and 1 or -1,
  exclude_ft = { 'kitty-scrollback' },
})
```

## [auto-save.nvim](https://github.com/Pocco81/auto-save.nvim)

Disable auto-save.nvim when kitty-scrollback.nvim is active.

```lua
require('auto-save').setup({
  enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
})
```