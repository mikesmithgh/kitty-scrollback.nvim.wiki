#!/usr/bin/env nvim -l

local configs = {
  ksb_builtin = vim.fn.readfile("../kitty-scrollback.nvim/lua/kitty-scrollback/configs/builtin.lua"),
  ksb_example = vim.fn.readfile("../kitty-scrollback.nvim/lua/kitty-scrollback/configs/example.lua"),
}

local result = {}
local result_ln = {}

for config_type, config_lines in pairs(configs) do
  local key
  for idx, line in pairs(config_lines) do
    local config_name = line:match([[%[prefix.*'(.*)'%].*function()]])
    if config_name or idx == #config_lines then
      if key then
        local value = result[key]
        for i = #value, 1, -1 do
          local prev_line = value[i]
          local end_of_function = prev_line:match("(.*end),$")
          if end_of_function then
            value[i] = end_of_function
            break
          else
            table.remove(value, i)
          end
        end
      end

      if config_name then
        key = config_type .. "_" .. config_name
        result_ln[key] = idx
      end
    elseif key then
      local value = result[key] or { "    function()" }
      table.insert(value, line)
      result[key] = value
    end
  end
end

local wiki_order = {
  "ksb_builtin_get_text_all",
  "ksb_example_get_text_all_plain",
  "ksb_builtin_last_cmd_output",
  "ksb_example_get_text_last_cmd_output_plain",
  "ksb_builtin_last_visited_cmd_output",
  "ksb_example_get_text_last_visited_cmd_output_plain",
  "ksb_example_callbacks",
  "ksb_example_status_win_autoclose",
  "ksb_example_status_win_show_timer",
  "ksb_example_status_win_simple",
  "ksb_example_status_win_try_detect_nerd_fonts",
  "ksb_example_get_text_first_cmd_output_on_screen",
  "ksb_example_get_text_first_cmd_output_on_screen_plain",
  "ksb_example_get_text_last_non_empty_output",
  "ksb_example_get_text_last_non_empty_output_plain",
  "ksb_example_get_text_screen",
  "ksb_example_get_text_screen_plain",
  "ksb_example_get_text_selection",
  "ksb_example_get_text_selection_plain",
  "ksb_example_get_text_selection_keep_selection",
  "ksb_example_highlight_overrides",
  "ksb_example_visual_selection_highlight_mode_reverse",
  "ksb_example_keymaps_custom",
  "ksb_example_keymaps_disabled",
  "ksb_example_paste_win_filetype",
  "ksb_example_paste_win_hide_mappings",
  "ksb_example_paste_win_highlight_as_float",
  "ksb_example_paste_win_register_disabled",
  "ksb_example_paste_win_register",
  "ksb_example_paste_win_winblend",
  "ksb_example_paste_win_winopts",
  "ksb_example_restore_opts",
  "ksb_example_status_win_disabled",
  "ksb_example_env_nvim_appname",
  "ksb_example_nvim_args_tokyonight",
  "ksb_builtin_checkhealth",
  "ksb_example_nvim_args_cellular_automation",
}

for idx, name in pairs(wiki_order) do
  local demo = [[
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_]] .. string.format("%02d", idx) .. [[_]] .. name .. [[.gif">
<a href="]] .. name .. [[">
  <div align="center"><sup>(click for video)<sup></div>
</a>
]]
  local fn = result[name]
  local ln = result_ln[name]
  local config_type = name:match("^ksb_(.-)_")
  vim.print([[<p align="center"><b>]] .. name .. [[</b></p>]])
  vim.print(demo)
  if fn then
    vim.print("**Configuration**")
    vim.print("")
    vim.print(
      "- Source: ["
        .. config_type
        .. ".lua#L"
        .. ln
        .. "](https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/lua/kitty-scrollback/configs/"
        .. config_type
        .. ".lua#L"
        .. ln
        .. ")"
    )
    vim.print("```lua")
    vim.print(table.concat(
      vim.tbl_map(function(l)
        return l:gsub("^    ", "")
      end, fn),
      "\n"
    ))
    vim.print("```")
  end
  vim.print("")
  vim.print("---")
  vim.print("")
end
