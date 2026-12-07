-- Ghostty (~/.config/ghostty/config)
-- Ghostty's bracket_right and backslash are physical keys; on the JIS layout they are the
-- keys labeled [ and ], so shift+cmd+[ / shift+cmd+] (tabs) and cmd+[ / cmd+] (panes)
-- already do what the Ghostty lines did, as Rex defaults.
-- JIS yen key types a backslash.
rex.bind("[IntlYen]", "pane.send_key", { key = "\\" })
