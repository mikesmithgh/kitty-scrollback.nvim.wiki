## Configuration Examples

### Find text in scrollback buffer / start in backward search

After kitty-scrollback.nvim loads, enter command-line mode with the search pattern "?" to start searching for text. The following creates a configurations with the name `search` and a mapping to open it with `kitty_mod+f`.

#### Plugin Configuration
```lua
require('kitty-scrollback').setup({
  search = {
    callbacks = {
      after_ready = function()
        vim.api.nvim_feedkeys('?', 'n', false)
      end,
    },
  },
})
```

#### Kitten Configuration
```
map kitty_mod+f kitty_scrollback_nvim --config search
```