-- Rex key bindings migrated from zellij, Ghostty and WezTerm.

-- Runs an action, then leaves every key mode (zellij's SwitchToMode "Normal").
rex.action{
  name  = "then_normal",
  title = "Run an action and return to normal mode",
  args  = { action = "string", args = "object?" },
  run   = function(ctx, args)
    rex.client.queue(args.action, args.args or {})
    rex.client.queue("client.mode.exit_all")
  end,
}

local function then_normal(action, args)
  return { action = action, args = args }
end

-- Binds key in each mode; "" is normal mode (no Rex mode).
local function bind_in(modes, key, action, args)
  for _, m in ipairs(modes) do
    rex.bind(m == "" and key or (m .. "/" .. key), action, args)
  end
end

local function except(list, ...)
  local skip, out = {}, {}
  for _, s in ipairs({ ... }) do skip[s] = true end
  for _, m in ipairs(list) do
    if not skip[m] then out[#out + 1] = m end
  end
  return out
end

------------------------------------------------------------------------
-- zellij (~/.config/zellij/config.kdl, clear-defaults=true)
------------------------------------------------------------------------

-- Modes the user stays in. locked is not exclusive: it must let keys reach the terminal.
local MODES = { "pane", "tab", "resize", "move", "scroll", "session", "tmux" }
for _, m in ipairs(MODES) do
  rex.mode(m, { exclusive = true })
end
-- Normal mode plus every mode except locked (shared_except "locked").
local ALL = { "", "pane", "tab", "resize", "move", "scroll", "session", "tmux" }

-- shared_except "locked"
bind_in(ALL, "alt+left",  "pane.focus", { direction = "left" })
bind_in(ALL, "alt+down",  "pane.focus", { direction = "down" })
bind_in(ALL, "alt+up",    "pane.focus", { direction = "up" })
bind_in(ALL, "alt+right", "pane.focus", { direction = "right" })
bind_in(ALL, "alt+h",     "pane.focus", { direction = "left" })
bind_in(ALL, "alt+j",     "pane.focus", { direction = "down" })
bind_in(ALL, "alt+k",     "pane.focus", { direction = "up" })
bind_in(ALL, "alt+l",     "pane.focus", { direction = "right" })
bind_in(ALL, "alt+i",     "client.tab.move", { direction = "backward" })
bind_in(ALL, "alt+o",     "client.tab.move", { direction = "forward" })
bind_in(ALL, "alt+n",     "pane.split", { direction = "auto" })
bind_in(ALL, "ctrl+g",    "client.mode.enter", { name = "locked" })

-- Mode entry keys (shared_except "locked" "<mode>" ...)
bind_in(except(ALL, "move"),    "ctrl+h", "client.mode.enter", { name = "move" })
bind_in(except(ALL, "session"), "ctrl+o", "client.mode.enter", { name = "session" })
bind_in(except(ALL, "scroll", "tmux"), "ctrl+b", "client.mode.enter", { name = "tmux" })
bind_in(except(ALL, "scroll"),  "ctrl+s", "client.mode.enter", { name = "scroll" })
bind_in(except(ALL, "tab"),     "ctrl+t", "client.mode.enter", { name = "tab" })
bind_in(except(ALL, "pane"),    "ctrl+p", "client.mode.enter", { name = "pane" })
bind_in(except(ALL, "resize"),  "ctrl+n", "client.mode.enter", { name = "resize" })

-- shared_except "normal" "locked" "entersearch" ...: enter and esc return to normal
bind_in(MODES, "enter", "client.mode.exit_all")
bind_in(MODES, "esc",   "client.mode.exit_all")

-- locked: only ctrl+g acts; the keys bound in normal mode go to the terminal.
rex.bind("locked/ctrl+g", "client.mode.exit_all")
for _, k in ipairs({ "ctrl+h", "ctrl+o", "ctrl+b", "ctrl+s", "ctrl+t", "ctrl+p", "ctrl+n",
                     "alt+left", "alt+down", "alt+up", "alt+right",
                     "alt+h", "alt+j", "alt+k", "alt+l", "alt+i", "alt+o", "alt+n" }) do
  rex.bind("locked/" .. k, "pane.send_key", { key = k })
end

-- pane
rex.bind("pane/left",  "pane.focus", { direction = "left" })
rex.bind("pane/down",  "pane.focus", { direction = "down" })
rex.bind("pane/up",    "pane.focus", { direction = "up" })
rex.bind("pane/right", "pane.focus", { direction = "right" })
rex.bind("pane/h",     "pane.focus", { direction = "left" })
rex.bind("pane/j",     "pane.focus", { direction = "down" })
rex.bind("pane/k",     "pane.focus", { direction = "up" })
rex.bind("pane/l",     "pane.focus", { direction = "right" })
rex.bind("pane/c",     "then_normal", then_normal("pane.rename"))
rex.bind("pane/d",     "then_normal", then_normal("pane.split", { direction = "down" }))
rex.bind("pane/f",     "then_normal", then_normal("pane.zoom"))
rex.bind("pane/n",     "then_normal", then_normal("pane.split", { direction = "auto" }))
rex.bind("pane/p",     "pane.focus_next")
rex.bind("pane/ctrl+p", "client.mode.exit_all")
rex.bind("pane/r",     "then_normal", then_normal("pane.split", { direction = "right" }))
rex.bind("pane/x",     "then_normal", then_normal("pane.close"))

-- tab
rex.bind("tab/left",  "client.tab.previous")
rex.bind("tab/down",  "client.tab.next")
rex.bind("tab/up",    "client.tab.previous")
rex.bind("tab/right", "client.tab.next")
rex.bind("tab/h",     "client.tab.previous")
rex.bind("tab/j",     "client.tab.next")
rex.bind("tab/k",     "client.tab.previous")
rex.bind("tab/l",     "client.tab.next")
for i = 1, 9 do
  rex.bind("tab/" .. i, "then_normal", then_normal("client.tab.goto", { index = i }))
end
rex.bind("tab/b",      "then_normal", then_normal("pane.move_to_new_tab"))
rex.bind("tab/n",      "then_normal", then_normal("client.tab.new"))
rex.bind("tab/r",      "then_normal", then_normal("client.tab.rename"))
rex.bind("tab/ctrl+t", "client.mode.exit_all")
rex.bind("tab/x",      "then_normal", then_normal("client.tab.close"))

-- resize
rex.bind("resize/left",   "pane.resize", { direction = "left" })
rex.bind("resize/down",   "pane.resize", { direction = "down" })
rex.bind("resize/up",     "pane.resize", { direction = "up" })
rex.bind("resize/right",  "pane.resize", { direction = "right" })
rex.bind("resize/h",      "pane.resize", { direction = "left" })
rex.bind("resize/j",      "pane.resize", { direction = "down" })
rex.bind("resize/k",      "pane.resize", { direction = "up" })
rex.bind("resize/l",      "pane.resize", { direction = "right" })
rex.bind("resize/ctrl+n", "client.mode.exit_all")

-- move
rex.bind("move/left",   "pane.move", { direction = "left" })
rex.bind("move/down",   "pane.move", { direction = "down" })
rex.bind("move/up",     "pane.move", { direction = "up" })
rex.bind("move/right",  "pane.move", { direction = "right" })
rex.bind("move/h",      "pane.move", { direction = "left" })
rex.bind("move/j",      "pane.move", { direction = "down" })
rex.bind("move/k",      "pane.move", { direction = "up" })
rex.bind("move/l",      "pane.move", { direction = "right" })
rex.bind("move/ctrl+h", "client.mode.exit_all")

-- scroll (shared_among "scroll" "search")
rex.bind("scroll/pagedown", "client.scroll.page_down")
rex.bind("scroll/pageup",   "client.scroll.page_up")
rex.bind("scroll/left",     "client.scroll.page_up")
rex.bind("scroll/down",     "client.scroll.lines", { count = 1 })
rex.bind("scroll/up",       "client.scroll.lines", { count = -1 })
rex.bind("scroll/right",    "client.scroll.page_down")
rex.bind("scroll/ctrl+b",   "client.scroll.page_up")
rex.bind("scroll/ctrl+c",   "then_normal", then_normal("client.scroll.bottom"))
rex.bind("scroll/d",        "client.scroll.pages", { count = 0.5 })
rex.bind("scroll/ctrl+f",   "client.scroll.page_down")
rex.bind("scroll/h",        "client.scroll.page_up")
rex.bind("scroll/j",        "client.scroll.lines", { count = 1 })
rex.bind("scroll/k",        "client.scroll.lines", { count = -1 })
rex.bind("scroll/l",        "client.scroll.page_down")
rex.bind("scroll/ctrl+s",   "client.mode.exit_all")
rex.bind("scroll/u",        "client.scroll.pages", { count = -0.5 })

-- session
rex.bind("session/ctrl+o", "client.mode.exit_all")

-- tmux
rex.bind("tmux/left",    "then_normal", then_normal("pane.focus", { direction = "left" }))
rex.bind("tmux/down",    "then_normal", then_normal("pane.focus", { direction = "down" }))
rex.bind("tmux/up",      "then_normal", then_normal("pane.focus", { direction = "up" }))
rex.bind("tmux/right",   "then_normal", then_normal("pane.focus", { direction = "right" }))
rex.bind("tmux/shift+'", "then_normal", then_normal("pane.split", { direction = "down" }))
rex.bind("tmux/shift+5", "then_normal", then_normal("pane.split", { direction = "right" }))
rex.bind("tmux/,",       "then_normal", then_normal("client.tab.rename"))
rex.bind("tmux/[",       "client.mode.enter", { name = "scroll" })
rex.bind("tmux/ctrl+b",  "then_normal", then_normal("pane.send_key", { key = "ctrl+b" }))
rex.bind("tmux/c",       "then_normal", then_normal("client.tab.new"))
rex.bind("tmux/h",       "then_normal", then_normal("pane.focus", { direction = "left" }))
rex.bind("tmux/j",       "then_normal", then_normal("pane.focus", { direction = "down" }))
rex.bind("tmux/k",       "then_normal", then_normal("pane.focus", { direction = "up" }))
rex.bind("tmux/l",       "then_normal", then_normal("pane.focus", { direction = "right" }))
rex.bind("tmux/n",       "then_normal", then_normal("client.tab.next"))
rex.bind("tmux/o",       "pane.focus_next")
rex.bind("tmux/p",       "then_normal", then_normal("client.tab.previous"))
rex.bind("tmux/z",       "then_normal", then_normal("pane.zoom"))
rex.bind("tmux/x",       "then_normal", then_normal("pane.close"))

------------------------------------------------------------------------
-- Ghostty (~/.config/ghostty/config)
------------------------------------------------------------------------
-- Ghostty's bracket_right and backslash are physical keys; on the JIS layout they are the
-- keys labeled [ and ], so shift+cmd+[ / shift+cmd+] (tabs) and cmd+[ / cmd+] (panes)
-- already do what the Ghostty lines did, as Rex defaults.
-- JIS yen key types a backslash.
rex.bind("[IntlYen]", "pane.send_key", { key = "\\" })
