-- Rex config: key bindings, custom actions and resume rules.
-- After editing: rebuild, then `rex config reload`. Check with `rex config check`.
-- Docs: https://www.superlogical.com/rex/docs/customize/config

-- Cmd+S toggles the sidebar instead of the default Cmd+/.
rex.bind("cmd+s", "client.sidebar.toggle")
rex.unbind("cmd+/", "client.sidebar.toggle")
