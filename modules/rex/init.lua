-- New tab
rex.bind("ctrl+b>c", "client.tab.new")

-- Splits
rex.bind("ctrl+b>s", "pane.split", { direction = "down" })
rex.bind("ctrl+b>v", "pane.split", { direction = "right" })

-- Close pane / tab
rex.bind("ctrl+b>x", "pane.close")
rex.bind("ctrl+b>shift+x", "client.tab.close")

-- Restart server
rex.bind("ctrl+b>shift+r", "client.server.restart")

-- Reload this config
rex.bind("ctrl+b>r", "client.config.reload")

-- Zoom a pane
rex.bind("ctrl+b>z", "pane.zoom")

-- Tab navigation (tmux: prefix n / p)
rex.bind("ctrl+b>n", "client.tab.next")
rex.bind("ctrl+b>p", "client.tab.previous")

-- Pane focus (tmux: prefix o / arrow keys)
rex.bind("ctrl+b>o", "pane.focus_next")
rex.bind("ctrl+b>h", "pane.focus.left")
rex.bind("ctrl+b>j", "pane.focus.down")
rex.bind("ctrl+b>k", "pane.focus.up")
rex.bind("ctrl+b>l", "pane.focus.right")

-- Balance panes (tmux: prefix space)
rex.bind("ctrl+b>space", "pane.balance")

-- Session switching
rex.bind("ctrl+b>shift+s", "session.switch")

-- Close the focused client (tmux: prefix d)
rex.bind("ctrl+b>d", "client.close")

-- Close the session (tmux: prefix q)
rex.bind("ctrl+b>q", "session.close")

-- Pass ctrl+b through when pressed twice (tmux does the same with prefix prefix).
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

-- Copy mode (tmux: prefix [ to enter; the mode is vi-style by default)
rex.bind("ctrl+b>[", "pane.copy_mode.enter")
