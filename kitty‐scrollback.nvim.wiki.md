> [!WARNING]\
> This wiki is a work in progress

## ksb_builtin_get_text_all
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_01_ksb_builtin_get_text_all.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_builtin_get_text_all">
  <div align="center"><sup>(click for video)<sup></div>
</a>

## ksb_example_get_text_all_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_02_ksb_example_get_text_all_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_all_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L48](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L48)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'all',
      ansi = false,
    },
  }
end
```
## ksb_builtin_last_cmd_output
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_03_ksb_builtin_last_cmd_output.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_builtin_last_cmd_output">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [builtin.lua#L5](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/builtin.lua#L5)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'last_cmd_output',
      ansi = true,
    },
  }
end
```
## ksb_example_get_text_last_cmd_output_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_04_ksb_example_get_text_last_cmd_output_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_last_cmd_output_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L72](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L72)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'last_cmd_output',
      ansi = false,
    },
  }
end
```
## ksb_builtin_last_visited_cmd_output
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_05_ksb_builtin_last_visited_cmd_output.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_builtin_last_visited_cmd_output">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [builtin.lua#L13](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/builtin.lua#L13)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'last_visited_cmd_output',
      ansi = true,
    },
  }
end
```
## ksb_example_last_visited_cmd_output_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_06_ksb_example_last_visited_cmd_output_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_last_visited_cmd_output_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

## ksb_example_callbacks
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_07_ksb_example_callbacks.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_callbacks">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L10](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L10)
```lua
function()
  local msg = {}
  return {
    callbacks = {
      after_setup = function()
        vim.defer_fn(function()
          table.insert(
            msg,
            '# kitty-scrollback after_setup callback triggered @ ' .. vim.fn.strftime('%c')
          )
        end, 1000)
      end,
      after_launch = function()
        vim.defer_fn(function()
          table.insert(
            msg,
            '# kitty-scrollback after_launch callback triggered @ ' .. vim.fn.strftime('%c')
          )
        end, 2000)
      end,
      after_ready = function(kitty_data, opts)
        vim.defer_fn(function()
          vim.cmd.startinsert()
          table.insert(
            msg,
            '# kitty-scrollback after_ready callback triggered @ ' .. vim.fn.strftime('%c')
          )
          table.insert(msg, '# kitty_data:')
          table.insert(msg, '# ' .. vim.fn.json_encode(kitty_data))
          table.insert(msg, '# opts:')
          table.insert(msg, '# ' .. vim.fn.json_encode(vim.inspect(opts)))
          vim.api.nvim_buf_set_lines(0, 0, -1, false, msg)
          vim.cmd.stopinsert()
        end, 3000)
      end,
    },
  }
end
```
## ksb_example_status_win_autoclose
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_08_ksb_example_status_win_autoclose.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_status_win_autoclose">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L308](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L308)
```lua
function()
  return {
    status_window = {
      autoclose = true,
    },
  }
end
```
## ksb_example_status_win_show_timer
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_09_ksb_example_status_win_show_timer.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_status_win_show_timer">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L322](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L322)
```lua
function()
  return {
    status_window = {
      show_timer = true,
    },
    callbacks = {
      after_setup = function()
        vim.loop.sleep(4000)
      end,
    },
  }
end
```
## ksb_example_status_win_simple
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_10_ksb_example_status_win_simple.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_status_win_simple">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L334](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L334)
```lua
function()
  return {
    status_window = {
      style_simple = true,
    },
  }
end
```
## ksb_example_status_win_try_detect_nerd_fonts
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_11_ksb_example_status_win_try_detect_nerd_fonts.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_status_win_try_detect_nerd_fonts">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L341](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L341)
```lua
function()
  return {
    status_window = {
      style_simple = not require('kitty-scrollback.kitty_commands').try_detect_nerd_font(),
    },
  }
end
```
## ksb_example_get_text_first_cmd_output_on_screen
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_12_ksb_example_get_text_first_cmd_output_on_screen.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_first_cmd_output_on_screen">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L56](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L56)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'first_cmd_output_on_screen',
      ansi = true,
    },
  }
end
```
## ksb_example_get_text_first_cmd_output_on_screen_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_13_ksb_example_get_text_first_cmd_output_on_screen_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_first_cmd_output_on_screen_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L64](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L64)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'first_cmd_output_on_screen',
      ansi = false,
    },
  }
end
```
## ksb_example_get_text_last_non_empty_output
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_14_ksb_example_get_text_last_non_empty_output.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_last_non_empty_output">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L80](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L80)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'last_non_empty_output',
      ansi = true,
    },
  }
end
```
## ksb_example_get_text_last_non_empty_output_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_15_ksb_example_get_text_last_non_empty_output_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_last_non_empty_output_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L88](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L88)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'last_non_empty_output',
      ansi = false,
    },
  }
end
```
## ksb_example_get_text_screen
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_16_ksb_example_get_text_screen.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_screen">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L104](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L104)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'screen',
      ansi = true,
    },
  }
end
```
## ksb_example_get_text_screen_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_17_ksb_example_get_text_screen_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_screen_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L112](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L112)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'screen',
      ansi = false,
    },
  }
end
```
## ksb_example_get_text_selection
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_18_ksb_example_get_text_selection.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_selection">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L120](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L120)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'selection',
      ansi = true,
    },
  }
end
```
## ksb_example_get_text_selection_plain
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_19_ksb_example_get_text_selection_plain.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_selection_plain">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L137](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L137)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'selection',
      ansi = false,
    },
  }
end
```
## ksb_example_get_text_selection_keep_selection
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_20_ksb_example_get_text_selection_keep_selection.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_get_text_selection_keep_selection">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L128](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L128)
```lua
function()
  return {
    kitty_get_text = {
      extent = 'selection',
      ansi = true,
      clear_selection = false,
    },
  }
end
```
## ksb_example_highlight_overrides
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_21_ksb_example_highlight_overrides.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_highlight_overrides">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L145](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L145)
```lua
function()
  return {
    highlight_overrides = {
      KittyScrollbackNvimNormal = {
        fg = '#ee82ee',
        bg = '#ee82ee',
      },
      KittyScrollbackNvimHeart = {
        fg = '#ff0000',
        bg = '#4b0082',
      },
      KittyScrollbackNvimSpinner = {
        fg = '#000099',
        bg = '#4b0082',
      },
      KittyScrollbackNvimReady = {
        fg = '#4b0082',
        bg = '#ffa500',
      },
      KittyScrollbackNvimKitty = {
        fg = '#ffa500',
        bg = '#000099',
      },
      KittyScrollbackNvimVim = {
        fg = '#008000',
        bg = '#000099',
      },
      KittyScrollbackNvimPasteWinNormal = {
        link = 'IncSearch',
      },
      KittyScrollbackNvimPasteWinFloatBorder = {
        link = 'IncSearch',
      },
      KittyScrollbackNvimPasteWinFloatTitle = {
        link = 'IncSearch',
      },
    },
  }
end
```
## ksb_example_keymaps_custom
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_22_ksb_example_keymaps_custom.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_keymaps_custom">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L184](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L184)
```lua
function()
  vim.keymap.set({ 'v' }, 'sY', '<Plug>(KsbVisualYankLine)', {})
  vim.keymap.set({ 'v' }, 'sy', '<Plug>(KsbVisualYank)', {})
  vim.keymap.set({ 'n' }, 'sY', '<Plug>(KsbNormalYankEnd)', {})
  vim.keymap.set({ 'n' }, 'sy', '<Plug>(KsbNormalYank)', {})
  vim.keymap.set({ 'n' }, 'syy', '<Plug>(KsbYankLine)', {})

  vim.keymap.set({ 'n' }, 'q', '<Plug>(KsbCloseOrQuitAll)', {})
  vim.keymap.set({ 'n', 't', 'i' }, 'ZZ', '<Plug>(KsbQuitAll)', {})

  vim.keymap.set({ 'n' }, '<tab>', '<Plug>(KsbToggleFooter)', {})
  vim.keymap.set({ 'n', 'i' }, '<cr>', '<Plug>(KsbExecuteCmd)', {})
  vim.keymap.set({ 'n', 'i' }, '<c-v>', '<Plug>(KsbPasteCmd)', {})
end
```
## ksb_example_keymaps_disabled
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_23_ksb_example_keymaps_disabled.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_keymaps_disabled">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L198](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L198)
```lua
function()
  return {
    keymaps_enabled = false,
  }
end
```
## ksb_example_paste_win_filetype
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_24_ksb_example_paste_win_filetype.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_filetype">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L203](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L203)
```lua
function()
  return {
    paste_window = {
      filetype = 'markdown',
    },
    callbacks = {
      after_ready = vim.schedule_wrap(function()
        local msg = {
          '',
          '\t',
          '',
          '# kitty-scrollback.nvim example',
          '',
          '## Change paste window filetype to `markdown`',
          '',
          '```lua',
          'paste_window = {',
          '  filetype = "markdown", -- change this to your desired filetype',
          '},',
          '```',
        }
        local curbuf = vim.api.nvim_get_current_buf()
        vim.cmd.startinsert()
        vim.fn.timer_start(250, function(t) ---@diagnostic disable-line: redundant-parameter
          if curbuf ~= vim.api.nvim_get_current_buf() then
            vim.fn.timer_stop(t)
            vim.api.nvim_buf_set_lines(0, 0, -1, false, msg)
            vim.cmd.stopinsert()
            vim.fn.setcursorcharpos(2, 4)
          end
        end, {
          ['repeat'] = 12,
        })
      end),
    },
  }
end
```
## ksb_example_paste_win_hide_footer
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_25_ksb_example_paste_win_hide_footer.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_hide_footer">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L240](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L240)
```lua
function()
  return {
    paste_window = {
      hide_footer = true,
    },
  }
end
```
## ksb_example_paste_win_highlight_as_float
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_26_ksb_example_paste_win_highlight_as_float.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_highlight_as_float">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L247](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L247)
```lua
function()
  return {
    paste_window = {
      highlight_as_normal_win = function()
        return false
      end,
    },
  }
end
```
## ksb_example_paste_win_register_disabled
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_27_ksb_example_paste_win_register_disabled.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_register_disabled">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L263](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L263)
```lua
function()
  return {
    paste_window = {
      yank_register_enabled = false,
    },
  }
end
```
## ksb_example_paste_win_register
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_28_ksb_example_paste_win_register.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_register">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L256](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L256)
```lua
function()
  return {
    paste_window = {
      yank_register = '*',
    },
  }
end
```
## ksb_example_paste_win_winblend
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_29_ksb_example_paste_win_winblend.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_winblend">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L270](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L270)
```lua
function()
  return {
    paste_window = {
      winblend = 50,
    },
  }
end
```
## ksb_example_paste_win_winopts
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_30_ksb_example_paste_win_winopts.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_paste_win_winopts">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L277](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L277)
```lua
function()
  return {
    paste_window = {
      winblend = 10,
      winopts_overrides = function()
        local h = vim.o.lines - 5 -- TODO: magic number 3 for footer and 2 for border
        return {
          border = 'solid',
          row = 0,
          col = 0,
          height = h < 1 and 3 or h, -- TODO: magic number 3 for footer
          width = vim.o.columns,
        }
      end,
      footer_winopts_overrides = function()
        return {
          border = 'single',
          title = ' kitty-scrollback.nvim ',
          title_pos = 'center',
        }
      end,
    },
  }
end
```
## ksb_example_restore_opts
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_31_ksb_example_restore_opts.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_restore_opts">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L301](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L301)
```lua
function()
  vim.o.termguicolors = true
  vim.o.number = true
  return {
    restore_options = true,
  }
end
```
## ksb_example_status_win_disabled
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_32_ksb_example_status_win_disabled.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_status_win_disabled">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [example.lua#L315](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L315)
```lua
function()
  return {
    status_window = {
      enabled = false,
    },
  }
end
```
## ksb_example_env_nvim_appname
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_33_ksb_example_env_nvim_appname.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_env_nvim_appname">
  <div align="center"><sup>(click for video)<sup></div>
</a>

## ksb_example_nvim_args_tokyonight
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_34_ksb_example_nvim_args_tokyonight.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_nvim_args_tokyonight">
  <div align="center"><sup>(click for video)<sup></div>
</a>

## ksb_example_nvim_args_cellular_automation
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_35_ksb_example_nvim_args_cellular_automation.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_example_nvim_args_cellular_automation">
  <div align="center"><sup>(click for video)<sup></div>
</a>

## ksb_builtin_checkhealth
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_36_ksb_builtin_checkhealth.gif">
<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#ksb_builtin_checkhealth">
  <div align="center"><sup>(click for video)<sup></div>
</a>

### Configuration
- Source: [builtin.lua#L21](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/builtin.lua#L21)
```lua
function()
  return {
    checkhealth = true,
  }
end
```