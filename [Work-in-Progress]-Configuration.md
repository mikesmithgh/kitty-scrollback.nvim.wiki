## ksb_example_callbacks
![callbacks](https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/62cba49d-0d1d-4795-b7bd-78cf1dda6141)


<details>

<summary>More</summary>

![callbacks-markup](https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/40c2ec77-da8c-4231-b42a-f50c078ba7c5)

https://github.com/mikesmithgh/kitty-scrollback.nvim/assets/10135646/24417241-4ad8-484d-a2d9-f0427c25b8a7

- [example.lua#L5](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/setup-config/lua/kitty-scrollback/configs/example.lua#L5)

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

