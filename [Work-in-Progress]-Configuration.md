# options

```
export KITTY_SCROLLBACK_NVIM_ALIAS=""  # add the absolute path to python/kitty_scrollback_nvim.py
```

## callbacks

| Options                                                          | Type                                                                             | Description                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| :--------------------------------------------------------------- | :------------------------------------------------------------------------------- | :--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| callbacks                                                        | `KsbCallbacks?`                                                                  | fire and forget callback functions                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| callbacks.after_setup                                            | `fun(kitty_data: KsbKittyData, opts: KsbOpts)?`                                  | callback executed after initializing kitty-scrollback.nvim                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |
| callbacks.after_launch                                           | `fun(kitty_data: KsbKittyData, opts: KsbOpts)?`                                  | callback executed after launch started to process the scrollback buffer                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| callbacks.after_ready                                            | `fun(kitty_data: KsbKittyData, opts: KsbOpts)?`                                  | callback executed after scrollback buffer is loaded and cursor is positioned                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |

<a href="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/Videos#callbacks">
  <img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/62cba49d-0d1d-4795-b7bd-78cf1dda6141" alt="callbacks">
  <div align="center"><sup>(click for video)<sup></div>
</a>

<details>

<summary>See more</summary>

![callbacks-markup](https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/40c2ec77-da8c-4231-b42a-f50c078ba7c5)


```sh
kitty @ kitten $KITTY_SCROLLBACK_NVIM_ALIAS --config ksb_example_callbacks
```

### ksb_example_callbacks
```lua
    --- Example configuration invoking callbacks with delays and prints timestamps
    --- Includes after_setup, after_launch, and after_ready callback functions
    --- and prints kitty_data and options that are passed to after_ready function
    --- This example is not practical and only for demonstration purposes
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
              table.insert(
                msg,
                '# kitty-scrollback after_ready callback triggered @ ' .. vim.fn.strftime('%c')
              )
              table.insert(msg, '# kitty_data:')
              table.insert(msg, '# ' .. vim.fn.json_encode(kitty_data))
              table.insert(msg, '# opts:')
              table.insert(msg, '# ' .. vim.fn.json_encode(vim.inspect(opts)))
              local curbuf = vim.api.nvim_get_current_buf()
              vim.cmd.startinsert()
              vim.fn.timer_start(250, function(t) ---@diagnostic disable-line: redundant-parameter
                if curbuf ~= vim.api.nvim_get_current_buf() then
                  vim.fn.timer_stop(t)
                  vim.api.nvim_buf_set_lines(0, 0, -1, false, msg)
                  vim.cmd.stopinsert()
                end
              end, {
                ['repeat'] = 12,
              })
            end, 3000)
          end,
        },
      }
    end
```

</details>

