<!-- START doctoc generated TOC please keep comment here to allow auto update -->
<!-- DON'T EDIT THIS SECTION, INSTEAD RE-RUN doctoc TO UPDATE -->
**Table of Contents**  *generated with [DocToc](https://github.com/thlorenz/doctoc)*

- [Advanced Configuration](#advanced-configuration)
  - [Examples](#examples)
  - [Useful Configurations](#useful-configurations)
    - [Find text in scrollback buffer / start in backward search](#find-text-in-scrollback-buffer--start-in-backward-search)
  - [Recommended Configurations for other plugins](#recommended-configurations-for-other-plugins)
    - [barbar.nvim](#barbarnvim)
    - [auto-save.nvim](#auto-savenvim)

<!-- END doctoc generated TOC please keep comment here to allow auto update -->

# Advanced Configuration

## Examples

See [Advanced Configuration Examples](Advanced-Configuration-Examples) for detailed demos of configuration options.

## Useful Configurations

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

## Recommended Configurations for other plugins

Recommended configurations for other plugins that may be impacted by kitty-scrollback.nvim.

### [auto-save.nvim](https://github.com/okuuva/auto-save.nvim)

Disable auto-save.nvim when kitty-scrollback.nvim is active.

```lua
require('auto-save').setup({
  enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
})
```

### [auto-session](https://github.com/rmagatti/auto-session)

Disable auto-session when kitty-scrollback.nvim is active.

```lua
require('auto-session').setup({
  auto_session_enabled = vim.env.KITTY_SCROLLBACK_NVIM ~= 'true',
})
```

### [barbar.nvim](https://github.com/romgrk/barbar.nvim)

Hide kitty-scrollback.nvim buffers in the tabline.

```lua
require('barbar').setup({
  auto_hide = vim.env.KITTY_SCROLLBACK_NVIM == 'true' and 1 or -1,
})
```