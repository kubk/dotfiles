-- Rex configuration.
-- Migrated from Ghostty: the source config binds no keys, so there are no bindings here.

rex.bind("cmd+shift+r", "session.rename")

-- Cmd+N: new session starting in ~/projects instead of ~
rex.action{
  name  = "new_project_session",
  title = "New Session in Projects",
  run   = function(ctx, args)
    local r, err = rex.call("session.create", {
      initial_windows = {{
        layout = rex.layout.block{
          flavor  = "com.superlogical.terminal.shell",
          options = { cwd = os.getenv("HOME") .. "/projects" },
        },
      }},
    })
    if err ~= nil then error(err, 0) end
    rex.client.queue("session.select", { session_id = r.session_id })
  end,
}

rex.bind("cmd+n", "new_project_session")
