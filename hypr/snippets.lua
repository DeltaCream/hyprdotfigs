local snippets = {}

function snippets.layout_bind(bind_table)
    return function ()
        local workspace = hl.get_active_special_workspace() or
                          hl.get_active_workspace()

        if not workspace then
            return
        end

        local layout = workspace.tiled_layout

        if bind_table[layout] then
            hl.dispatch(bind_table[layout])
        end
    end
end

function snippets.minimize_window()
    return function ()
        if hl.get_workspace("special:minimized") then
                hl.dispatch(hl.dsp.window.move({ workspace = hl.get_active_workspace(), window = "tag:minimized" }))
                hl.dispatch(hl.dsp.window.clear_tags({ window = "tag:minimized" }))
            else
                hl.dispatch(hl.dsp.window.tag({ tag = "minimized", window = hl.get_active_window() }))
                hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized", follow = false }))
        end
    end
end

function snippets.starts_with(string, prefix)
    return string:find(prefix, 1, true) == 1
end

function snippets.toggle_game_mode()
    return function ()
        local game_mode = (hl.get_config("animations.enabled") == false)

        if game_mode then
            hl.exec_cmd("hyprctl notify 1 5000 \"rgb(d20f39)\" \"Gamemode [OFF]\"")
            hl.exec_cmd("hyprctl reload")
            return
        end

        hl.config({
            general = {
                gaps_in = 0, gaps_out = 0, -- Disable gaps
                border_size = 0,
            },

            animations = {
                enabled = false, -- Disable animations
            },

            -- Disable blur, shadow and window rounding
            decoration = {
                shadow = { enabled = false },
                blur = { enabled = false },
                rounding = 0,
            }
        })
        hl.exec_cmd("hyprctl notify 1 5000 \"rgb(40a02b)\" \"Gamemode [ON]\"")
    end
end

function snippets.cycle_layout()
    return function ()
        local layouts   = { "scrolling", "dwindle", "master", "monocle" }
        local workspace = hl.get_active_workspace()
        if hl.get_active_special_workspace() then
            workspace = hl.get_active_special_workspace()
        end

        local next_layout = "dwindle"

        if not workspace then
            return
        end

        for i = 1, #layouts do
            if layouts[i] == workspace.tiled_layout then
                local next_layout_idx = (i % #layouts) + 1
                next_layout = layouts[next_layout_idx]
                break
            end
        end

        if workspace.special then
            hl.workspace_rule({ workspace = tostring(workspace.name), layout = next_layout })
        else
            hl.workspace_rule({ workspace = tostring(workspace.name), layout = next_layout })
        end
    end
end

return snippets
