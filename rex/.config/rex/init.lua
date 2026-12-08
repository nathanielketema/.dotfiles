rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>f", "pane.float")
rex.bind("ctrl+a>shift+f", "pane.minimize_floating")
rex.bind("ctrl+a>[", "pane.copy_mode.enter")

rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>m", "pane.zoom")
rex.bind("repeat/m", "pane.zoom")

local home = os.getenv("HOME")
local rex_cli_dir = home .. "/Library/Application Support/com.superlogical.rex/RexServer/Versions/Current/Rex Server.app/Contents/MacOS"
local sessionizer = home .. "/personal/scripts/zig-out/bin/sessionizer"

rex.action({
  name = "open_directory_session",
  title = "Open Directory Session",
  args = { path = "string" },
  run = function(ctx, args)
    if not ctx.session_id then error("Open Directory Session needs an active Rex session", 0) end

    local result, err = rex.exec({ sessionizer, args.path }, {
      env = {
        PATH = rex_cli_dir .. ":" .. (os.getenv("PATH") or "/usr/bin:/bin"),
        TMUX = false,
        REX_SESSION = ctx.session_id,
        REX_BLOCK = ctx.block_id or false,
        REX_CLIENT = ctx.client_id or false,
      },
    })
    if not result then error(err, 0) end
    if not result.ok then
      error(result.stderr ~= "" and result.stderr or "Sessionizer exited with status " .. result.code, 0)
    end
  end,
})

rex.bind("ctrl+a>shift+h", "open_directory_session", { path = home })
rex.bind("repeat/shift+h", "open_directory_session", { path = home })
rex.bind("ctrl+a>shift+d", "open_directory_session", { path = home .. "/.dotfiles" })
rex.bind("repeat/shift+d", "open_directory_session", { path = home .. "/.dotfiles" })
rex.bind("ctrl+a>shift+n", "open_directory_session", { path = home .. "/personal/notes" })
rex.bind("repeat/shift+n", "open_directory_session", { path = home .. "/personal/notes" })
rex.bind("ctrl+a>shift+s", "open_directory_session", { path = home .. "/personal/scripts" })
rex.bind("repeat/shift+s", "open_directory_session", { path = home .. "/personal/scripts" })
rex.bind("ctrl+a>shift+e", "open_directory_session", { path = home .. "/personal/neetcode" })
rex.bind("repeat/shift+e", "open_directory_session", { path = home .. "/personal/neetcode" })
