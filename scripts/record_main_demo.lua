#!/usr/bin/env nvim -l

if vim.fn.has("nvim-0.10") <= 0 then
  vim.opt.runtimepath:append("/Users/mike/gitrepos/kitty-scrollback.nvim")
  require("kitty-scrollback.backport").setup()
end

local tmpdir = vim.system({ "mktemp", "-d" }):wait().stdout:gsub("\n", "")
local tmpsock = tmpdir .. "/kitty-scrollback-nvim.sock"
local now = vim.fn.strftime("%m-%d-%Y %H:%M:%S", vim.fn.localtime())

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
local screencapture_count = -1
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

kitty_remote_send_text([[
echo '-- demo' >> README.md
echo '-- demo' >> lua/kitty-scrollback/init.lua
echo '-- demo' >> lua/kitty-scrollback/api.lua
echo '-- demo' >> lua/kitty-scrollback/health.lua
]])

pause(2)
kitty_remote_send_text("clear\n")
pause(2)

start_screencapture("kitty_scrollback_nvim")

local demo_text = {
  [[git status]],
  [[\n]], -- enter
  [[__open_ksb]],
  [[?README.md]],
  [[\n]], -- enter
  [[\x16]], -- control+v
  [[jjj$yddggI]],
  [[git checkout ]],
  [[\x1b]], -- esc
  [[j0]],
  [[\x16]], -- control+v
  [[GI]],
  [[git add ]],
  [[\x1b]], -- esc
  [[\x1b[13;5u]], -- control+enter
  [[pause]],
  [[pause]],
  [[git status]],
  [[\n]],
  [[__open_ksb]],
  [[6k3VyggOlolcat <<EOF]],
  [[\x1b]], -- esc
  [[\x1b[13;2u]], -- shift+enter
  [[\n]], -- enter
  [[EOF]],
  [[\n]], -- enter
  [[echo nice]],
  [[pause]],
  [[__open_ksb]],
  [[a]],
  [[\x1b]], -- esc
  [[g?a | cowsay -f /opt/homebrew/share/cows/stegosaurus.cow | lolcat]],
  [[\x1b]], -- esc
  [[\x1b[13;5u]], -- control+enter
}
for _, line in pairs(demo_text) do
  if line == "pause" then
    pause()
  elseif line == "__open_ksb" then
    pause()
    kitty_remote_kitten_kitty_scrollback_nvim()
    pause()
  elseif line:match("^\\") then
    pause(0.2)
    kitty_remote_send_text(line)
    pause(0.2)
  else
    line:gsub(".", function(c)
      kitty_remote_send_text(c)
      pause(0.03)
    end)
  end
end

pause(1)
stop_screencapture()

pause(2)
kitty_instance:kill(2)
