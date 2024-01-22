#!/usr/bin/env nvim -l

local configs = {
  builtin = vim.fn.readfile("../kitty-scrollback.nvim/lua/kitty-scrollback/configs/builtin.lua"),
  example = vim.fn.readfile("../kitty-scrollback.nvim/tests/example.lua"),
}

local config_results = {}

for _, config_lines in pairs(configs) do
  local result = {}
  for idx, line in pairs(config_lines) do
    local config_name = line:match("^%s*(ksb_%w+_.+) = .*")
    if config_name then
      table.insert(result, {
        name = config_name,
        start = idx,
      })
    end
  end

  for idx, v in ipairs(result) do
    if idx == #result then
      result[idx]["stop"] = #config_lines - 1
    else
      result[idx]["stop"] = result[idx + 1]["start"] - 1
    end
    local content = {}
    for i = result[idx]["start"], result[idx]["stop"] do
      table.insert(content, config_lines[i])
    end
    if content[1] then
      content[1] = string.gsub(content[1], "^%s*(ksb_%w+_.+) = ", "")
    end
    result[idx]["content"] = content
    config_results[v.name] = result[idx]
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
  "ksb_example_status_win_vim",
  "ksb_example_status_win_simple",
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
  "ksb_example_nvim_args_darkblue",
  "ksb_builtin_checkhealth",
}

local config_paths = {
  builtin = "https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/lua/kitty-scrollback/configs/builtin.lua",
  example = "https://github.com/mikesmithgh/kitty-scrollback.nvim/blob/main/lua/kitty-scrollback/tests/example.lua",
}

for idx, name in ipairs(wiki_order) do
  local demo = [[
<img src="https://github.com/mikesmithgh/kitty-scrollback.nvim/wiki/assets/kitty_scrollback_screencapture_]] .. string.format("%02d", idx) .. [[_]] .. name .. [[.gif">
<a href="]] .. name .. [[">
  <div align="center"><sup>(click for video)<sup></div>
</a>
]]
  local config = config_results[name] or {}
  local config_type = name:match("^ksb_(.-)_")
  local config_path = config_paths[config_type]
  vim.print([[<p align="center"><b>]] .. name .. [[</b></p>]])
  vim.print(demo)
  if config.content then
    local start_stop = ("#L%s-L%s"):format(config.start, config.stop)
    vim.print("**Configuration**")
    vim.print("")
    vim.print("- Source: [" .. config_type .. ".lua" .. start_stop .. "](" .. config_path .. start_stop .. ")")
    vim.print("```lua")
    vim.print(table.concat(
      vim.tbl_map(function(l)
        return l:gsub("^  ", "")
      end, config.content),
      "\n"
    ))
    vim.print("```")
  end
  vim.print("")
  vim.print("---")
  vim.print("")
end
