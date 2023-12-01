#!/usr/bin/env nvim -l

if vim.fn.has("nvim-0.10") <= 0 then
  vim.opt.runtimepath:append("/Users/mike/gitrepos/kitty-scrollback.nvim")
  require("kitty-scrollback.backport").setup()
end

local tmpdir = vim.system({ "mktemp", "-d" }):wait().stdout:gsub("\n", "")
local tmpsock = tmpdir .. "/kitty-scrollback-nvim.sock"
local now = vim.fn.strftime("%m-%d-%Y %H:%M:%S", vim.fn.localtime())
local cowthink_stdout = vim.system({ "cowthink", "-f", "/opt/homebrew/share/cows/stegosaurus.cow", "nice @" .. now }):wait().stdout or ""

local kitty_cmd = {
  "kitty",
  "--listen-on=unix:" .. tmpsock,
  "--override",
  "enabled_layouts=fat:bias=90",
  "--override",
  "initial_window_width=2000",
  "--override",
  "initial_window_height=800",
}

local function kitty_remote_cmd()
  return { "kitty", "@", "--to", "unix:" .. tmpsock }
end

local function kitty_remote_send_text_cmd(txt)
  return vim.list_extend(kitty_remote_cmd(), { "send-text", txt })
end

local function kitty_remote_send_text(txt, ...)
  return vim.system(kitty_remote_send_text_cmd(txt), ...):wait()
end

local function kitty_remote_set_title_cmd(title)
  return vim.list_extend(kitty_remote_cmd(), { "set-window-title", title })
end

local function kitty_remote_set_title(title, ...)
  return vim.system(kitty_remote_set_title_cmd(title), ...)
end

local function kitty_remote_close_window_cmd()
  return vim.list_extend(kitty_remote_cmd(), { "close-window" })
end

local function kitty_remote_close_window()
  return vim.system(kitty_remote_close_window_cmd()):wait()
end

local function kitty_remote_ls_cmd()
  return vim.list_extend(kitty_remote_cmd(), { "ls" })
end

local function kitty_remote_ls()
  return vim.system(kitty_remote_ls_cmd())
end

local function kitty_remote_kitten_cmd()
  return vim.list_extend(kitty_remote_cmd(), { "kitten" })
end

local function kitty_remote_kitten_kitty_scrollback_nvim_cmd(ksb_args)
  local kitten_args = vim.list_extend({ "/Users/mike/gitrepos/kitty-scrollback.nvim/python/kitty_scrollback_nvim.py" }, ksb_args or {})
  return vim.list_extend(kitty_remote_kitten_cmd(), kitten_args)
end

local function kitty_remote_kitten_kitty_scrollback_nvim(ksb_args, ...)
  return vim.system(kitty_remote_kitten_kitty_scrollback_nvim_cmd(ksb_args), ...)
end

local function kitty_remote_kitten_kitty_scroll_prompt_cmd(direction, select_cmd_output)
  local kitten_args = {
    "/Users/mike/gitrepos/kitty-scrollback.nvim/python/kitty_scroll_prompt.py",
    direction or 0,
  }
  if select_cmd_output then
    table.insert(kitten_args, "true")
  end
  return vim.list_extend(kitty_remote_kitten_cmd(), kitten_args)
end

local function kitty_remote_kitten_kitty_scroll_prompt(direction, select_cmd_output, ...)
  return vim.system(kitty_remote_kitten_kitty_scroll_prompt_cmd(direction, select_cmd_output), ...)
end

local function pause(delay)
  vim.uv.sleep((delay or 0.5) * 1000)
end

local function kitty_remote_kitten_kitty_scroll_prompt_and_pause(direction, select_cmd_output, ...)
  local result = vim.system(kitty_remote_kitten_kitty_scroll_prompt_cmd(direction, select_cmd_output), ...):wait()
  pause(1)
  return result
end

local function move_forward_one_prompt()
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(1)
end

local function move_backward_one_prompt()
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(-1)
end

local function move_to_first_prompt()
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(0)
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(-3)
end

local function move_to_last_prompt()
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(0)
  kitty_remote_kitten_kitty_scroll_prompt_and_pause(3)
end

local function ksb(config_type, ksb_args, opts)
  local o = opts or {}
  kitty_remote_kitten_kitty_scrollback_nvim(ksb_args)
  pause(o.before)
  if o.show_text == nil or o.show_text then
    kitty_remote_send_text([[a]])
    pause()
    kitty_remote_send_text([[# ]] .. config_type .. [[ > kitty_scrollback_nvim ]] .. vim.fn.join(ksb_args or {}, " "))
    kitty_remote_send_text([[\e0]])
  end
  pause()
  if o.msg then
    pause()
    kitty_remote_send_text([[o]])
    pause()
    kitty_remote_send_text(o.msg)
    kitty_remote_send_text([[\egg0]])
  end
  pause(o.after or 4)
  if not o.keep_open then
    kitty_remote_close_window()
  end
  pause()
end

local function ksb_b(...)
  ksb("builtin", ...)
end

local function ksb_e(...)
  ksb("example", ...)
end

local function ksb_builtin_last_visited_cmd_output_and_move_forward()
  ksb_b({ "--config", "ksb_builtin_last_visited_cmd_output" }, {
    msg = [[
default configuration for the mousemap `ctrl+shift+right`

Show clicked command output in kitty-scrollback.nvim
]],
  })
  move_forward_one_prompt()
end

local function ksb_example_last_visited_cmd_output_plain_and_move_forward()
  ksb_b(
    { "--config", "ksb_example_get_text_last_visited_cmd_output_plain" },
    { msg = [[
Show clicked command plaintext output in kitty-scrollback.nvim
]] }
  )
  move_forward_one_prompt()
end

local kitty_instance = vim.system(kitty_cmd)
vim.print(("starting kitty with pid %s on socket %s..."):format(kitty_instance.pid, tmpsock))

local ready = false
vim.fn.wait(5000, function()
  ready = (kitty_remote_ls():wait().code == 0)
  return ready
end)

if not ready then
  vim.notify("kitty is not ready for remote connections, exiting", vim.log.levels.ERROR)
  os.exit(1)
end
vim.notify("kitty is ready for remote connections", vim.log.levels.INFO)

local kitty_win_pid = vim.system({ "pgrep", "-f", "listen-on=unix:" .. tmpsock }):wait().stdout:gsub("\n", "")
local pdubs_stdout = vim.system({ "pdubs", kitty_win_pid }):wait().stdout
local window_info = vim.json.decode(pdubs_stdout)[1].kCGWindowBounds
local screencapture_count = 0
local screencapture_jobid
local function start_screencapture(name)
  screencapture_count = screencapture_count + 1

  local fname = "assets/kitty_scrollback_screencapture_" .. string.format("%02d", screencapture_count) .. "_" .. name .. ".mov"

  local screencapture_cmd = {
    "screencapture",
    "-R" .. window_info.X .. "," .. window_info.Y .. "," .. window_info.Width .. "," .. window_info.Height,
    "-x",
    "-o",
    "-v",
    fname,
  }
  vim.fn.delete(fname)
  screencapture_jobid = vim.fn.jobstart(screencapture_cmd)
  pause(1.5)
end
local function stop_screencapture()
  if screencapture_jobid then
    pause()
    vim.uv.kill(vim.fn.jobpid(screencapture_jobid), "sigint")
    screencapture_jobid = nil
    pause()
  end
end

-- kitty_remote_set_title('kitty-scrollback.nvim demo @ ' .. now)
pause(3) -- wait for PS1 prompt

kitty_remote_send_text([[
cd /Users/mike/gitrepos/kitty-scrollback.nvim
]])
pause(2)
kitty_remote_send_text("clear\n")
pause(2)

start_screencapture("ksb_builtin_get_text_all")

kitty_remote_send_text([[
printf "\\033[0m\\033[38;2;167;192;128m\\n" &&
]])
kitty_remote_send_text([[
figlet -f cyberlarge -c -w 165 kitty-scrollback.nvim &&
]])
kitty_remote_send_text([[
printf "\\033[0m\\n"
]])
pause()
kitty_remote_send_text([[
eza --tree --icons ../kitty-scrollback.nvim/lua
]])
pause()
kitty_remote_send_text([[
lolcat --freq=0.15 --spread=1.5 --truecolor -
]])
pause()
kitty_remote_send_text(cowthink_stdout)
pause()
kitty_remote_send_text([[\x04]]) -- <C-d>
pause()
kitty_remote_send_text([[
figlet -f cyberlarge -c -w 165 kitty-scrollback.nvim | lolcat
]])
pause()
kitty_remote_send_text([[
colortest


]])
pause()

ksb_b( -- ready
  {},
  {
    msg = [[
default configuration for the keymap `kitty_mod+h`

Browse scrollback buffer in kitty-scrollback.nvim
]],
  }
)

stop_screencapture()
start_screencapture("ksb_example_get_text_all_plain")

ksb_e({ "--config", "ksb_example_get_text_all_plain" }, { msg = [[
Browse plaintext scrollback buffer in kitty-scrollback.nvim
]] })

stop_screencapture()
start_screencapture("ksb_builtin_last_cmd_output")

ksb_b( -- ready
  { "--config", "ksb_builtin_last_cmd_output" },
  {
    msg = [[
default configuration for the keymap `kitty_mod+g`

Browse output of the last shell command in kitty-scrollback.nvim
]],
  }
)

stop_screencapture()
start_screencapture("ksb_example_get_text_last_cmd_output_plain")

ksb_e({
  "--config",
  "ksb_example_get_text_last_cmd_output_plain",
}, { msg = [[
Browse the plaintext output of the last shell command in kitty-scrollback.nvim
]] })

stop_screencapture()
start_screencapture("ksb_builtin_last_visited_cmd_output")

move_to_first_prompt()
for i = 1, 3 do
  ksb_builtin_last_visited_cmd_output_and_move_forward() -- ready
end

stop_screencapture()
start_screencapture("ksb_example_get_text_last_visited_cmd_output_plain")

move_to_first_prompt()
for i = 1, 3 do
  ksb_example_last_visited_cmd_output_plain_and_move_forward()
end

stop_screencapture()
start_screencapture("ksb_example_callbacks")

ksb_e({ "--config", "ksb_example_callbacks" }, {
  after = 6,
  msg = [[
Capture the timestamps of when the callbacks after_setup, after_launch, and after_ready are executed
]],
})

stop_screencapture()
start_screencapture("ksb_example_status_win_autoclose")

ksb_e({ "--config", "ksb_example_status_win_autoclose" }, {
  msg = [[
status_window auto_close is true, notice status window closes in the top right of the screen
]],
})

stop_screencapture()
start_screencapture("ksb_example_status_win_show_timer")

ksb_e({ "--config", "ksb_example_status_win_show_timer" }, {
  before = 10,
  msg = [[
status_window show_timer is true, show timer while loading screen is waiting for kitty-scrollback.nvim to finish processing the scrollback buffer
]],
})

stop_screencapture()
start_screencapture("ksb_example_status_win_nvim")

ksb_e(
  { "--config", "ksb_example_status_win_nvim" },
  { msg = [[
status_window icons nvim is '', use nerd font icon '' instead of nerd font icon ''
]] }
)

stop_screencapture()
start_screencapture("ksb_example_status_win_simple")

ksb_e({ "--config", "ksb_example_status_win_simple" }, { msg = [[
status_window style_simple is true, use plaintext instead of nerd font icons
]] })

stop_screencapture()
start_screencapture("ksb_example_get_text_first_cmd_output_on_screen")

move_to_first_prompt()
ksb_e({ "--config", "ksb_example_get_text_first_cmd_output_on_screen" }, {
  before = 1,
  msg = [[
first_cmd_output_on_screen means the output of the first command that was run in the window on screen
]],
})

stop_screencapture()
start_screencapture("ksb_example_get_text_first_cmd_output_on_screen_plain")

ksb_e({ "--config", "ksb_example_get_text_first_cmd_output_on_screen_plain" }, {
  before = 1,
  msg = [[
first_cmd_output_on_screen means the output of the first command that was run in the window on screen
]],
})

stop_screencapture()
start_screencapture("ksb_example_get_text_last_non_empty_output")

move_to_last_prompt()

ksb_e({
  "--config",
  "ksb_example_get_text_last_non_empty_output",
}, {
  msg = [[
The output from the last command run in the window that had some non empty output
]],
})

stop_screencapture()
start_screencapture("ksb_example_get_text_last_non_empty_output_plain")

ksb_e({
  "--config",
  "ksb_example_get_text_last_non_empty_output_plain",
}, {
  msg = [[
The plaintext output from the last command run in the window that had some non empty output
]],
})

stop_screencapture()
start_screencapture("ksb_example_get_text_screen")

ksb_e({
  "--config",
  "ksb_example_get_text_screen",
}, { msg = [[
All text currently on the screen, excluding the scrollback history
]] })

stop_screencapture()
start_screencapture("ksb_example_get_text_screen_plain")

ksb_e({
  "--config",
  "ksb_example_get_text_screen_plain",
}, { msg = [[
All text currently on the screen as plaintext, excluding the scrollback history
]] })

stop_screencapture()
start_screencapture("ksb_example_get_text_selection")

kitty_remote_kitten_kitty_scroll_prompt_and_pause(0, true)
ksb_e({
  "--config",
  "ksb_example_get_text_selection",
}, { msg = [[
Currently selected text
]] })

stop_screencapture()
start_screencapture("ksb_example_get_text_selection_plain")

kitty_remote_kitten_kitty_scroll_prompt_and_pause(0, true)
ksb_e({
  "--config",
  "ksb_example_get_text_selection_plain",
}, { msg = [[
Currently selected text as plaintext
]] })

stop_screencapture()
start_screencapture("ksb_example_get_text_selection_keep_selection")

kitty_remote_kitten_kitty_scroll_prompt_and_pause(0, true)
ksb_e({
  "--config",
  "ksb_example_get_text_selection_keep_selection",
}, { msg = [[
Currently selected text, keep text selected after closing kitty-scrollback.nvim
]] })

stop_screencapture()
start_screencapture("ksb_example_highlight_overrides")

ksb_e({
  "--config",
  "ksb_example_highlight_overrides",
}, { msg = [[
Custom KittyScrollbackNvim highlight overrides
]], keep_open = true })
kitty_remote_send_text([[VG]])
pause(2)
kitty_remote_send_text([[\e\e]])
pause()
kitty_remote_send_text([[V15k]])
pause(2)
kitty_remote_close_window()
pause()

stop_screencapture()
start_screencapture("ksb_example_visual_selection_highlight_mode_reverse")

ksb_e({
  "--config",
  "ksb_example_visual_selection_highlight_mode_reverse",
}, {
  msg = [[
ksb_example_visual_selection_highlight_mode is set to 'reverse'
visual selection in scrollback buffer window is revered
visual selection in other windows is the same as hl-Visual
]],
  keep_open = true,
})
kitty_remote_send_text([[VG]])
pause(2)
kitty_remote_send_text([[\e\e]])
pause()
kitty_remote_send_text([[V15k]])
pause(2)
kitty_remote_close_window()
pause()

stop_screencapture()

start_screencapture("ksb_example_keymaps_custom")

ksb_e(
  { "--config", "ksb_example_keymaps_custom" },
  {},
  [[
Custom keymap overrides
]]
)

stop_screencapture()
start_screencapture("ksb_example_keymaps_disabled")

ksb_e({ "--config", "ksb_example_keymaps_disabled" }, { msg = [[
Disable keymaps, keymaps_enabled is set to false
]] })

stop_screencapture()
start_screencapture("ksb_example_paste_win_filetype")

ksb_e({
  "--config",
  "ksb_example_paste_win_filetype",
}, { msg = [[
# Set a custom filetype for the paste window
]], before = 4 })

stop_screencapture()
start_screencapture("ksb_example_paste_win_hide_mappings")

ksb_e({ "--config", "ksb_example_paste_win_hide_mappings" }, { msg = [[
paste_window hide_footer is set to true, hide paste window footer
]] })

stop_screencapture()
start_screencapture("ksb_example_paste_win_highlight_as_float")

ksb_e({ "--config", "ksb_example_paste_win_highlight_as_float" }, {
  msg = [[
paste_window highlight_as_normal_win is set to false, disable paste window highlight as normal
]],
})

stop_screencapture()
start_screencapture("ksb_example_paste_win_register_disabled")

ksb_e({ "--config", "ksb_example_paste_win_register_disabled" }, {
  msg = [[
paste_window yank_register_enabled is set to false

yanks to " perform normal Neovim behavior and no longer open the paste window

]],
  after = 2,
  keep_open = true,
})
kitty_remote_send_text([[:q]])
pause()
kitty_remote_send_text([[

3{v5k
]])
pause(2)
kitty_remote_send_text([[
:yank "
]])
pause(1)
kitty_remote_send_text([[
:='yank to " did not open the paste window'
]])
pause(2)
kitty_remote_send_text([[
:=vim.fn.getreg('"')
]])
pause(4)
kitty_remote_close_window()
pause()

stop_screencapture()
start_screencapture("ksb_example_paste_win_register")

ksb_e({ "--config", "ksb_example_paste_win_register" }, {
  msg = [[
paste_window yank_register is set to *
change the default register from " to *

yanks to * register open the paste window
yanks to " perform normal Neovim behavior

]],
  after = 2,
  keep_open = true,
})
kitty_remote_send_text([[:q]])
pause()
kitty_remote_send_text([[

4{v5k
]])
pause(2)
kitty_remote_send_text([[
:yank *
]])
pause()
kitty_remote_send_text([[G]])
pause(2)
kitty_remote_send_text([[
:=vim.fn.getreg('*')
]])
pause(4)
kitty_remote_close_window()
pause()

stop_screencapture()
start_screencapture("ksb_example_paste_win_winblend")

ksb_e({ "--config", "ksb_example_paste_win_winblend" }, {
  msg = [[
paste_window winblend set to 50
]],
})

stop_screencapture()
start_screencapture("ksb_example_paste_win_winopts")

ksb_e({ "--config", "ksb_example_paste_win_winopts" }, { msg = [[
Customized paste winopts with maximized window and winblend
]] })

stop_screencapture()
start_screencapture("ksb_example_restore_opts")

ksb_e({ "--config", "ksb_example_restore_opts" }, {
  msg = [[
restore_options is true, original values of overridden options have been restored. For example, line numbers
]],
})

stop_screencapture()
start_screencapture("ksb_example_status_win_disabled")

ksb_e({
  "--config",
  "ksb_example_status_win_disabled",
}, {
  msg = [[
status_window is disabled, notice no status window is displayed in the top right of the screen
]],
})

stop_screencapture()
start_screencapture("ksb_example_env_nvim_appname")

ksb_e({ "--no-nvim-args", "--env", "NVIM_APPNAME=ksb-nvim" }, {
  msg = [[
NVIM_APPNAME is set to ksb-nvim
]],
  keep_open = true,
})
kitty_remote_send_text([[
:=vim.env.NVIM_APPNAME
]])
pause(2)
kitty_remote_send_text([[

:=vim.fn.stdpath('config')
]])
pause(2)
kitty_remote_close_window()
pause()

stop_screencapture()
start_screencapture("ksb_example_nvim_args_tokyonight")

ksb_e( -- ready
  { "--nvim-args", "-c", "colorscheme tokyonight" },
  {
    before = 2,
    after = 6,
    msg = [[
# tokyonight.nvim (https://github.com/folke/tokyonight.nvim)

> A dark and light Neovim theme written in Lua ported from the Visual Studio Code TokyoNight theme.
> Includes extra themes for Kitty, Alacritty, iTerm and Fish.\n\n# TOKYONIGHHHHHHHHHHHHHHHHHHHHHTTTTTTTTTTTTTTTTTTTTTTT!!?!1!!!!!!
]],
  }
)

stop_screencapture()
start_screencapture("ksb_builtin_checkhealth")

ksb_b({ "--config", "ksb_builtin_checkhealth" }, {
  show_text = false,
})

stop_screencapture()
start_screencapture("ksb_example_nvim_args_cellular_automation")

ksb_e( -- ready
  {
    "--nvim-args",
    "-c",
    'lua vim.defer_fn(function() vim.cmd.close(); vim.api.nvim_set_option_value("filetype", "sh", { buf = 0 }); vim.cmd("silent! CellularAutomaton make_it_rain") end, 6000)',
  },
  {
    before = 2,
    after = 7,
    msg = [[
# cellular-automaton.nvim (https://github.com/Eandrju/cellular-automaton.nvim)\n\n> A useless plugin that might help you cope with stubbornly broken tests or overall lack of sense in life.\n> It lets you execute aesthetically pleasing, cellular automaton animations based on the content of neovim buffer.
]],
  }
)

stop_screencapture()

kitty_instance:kill(2)
