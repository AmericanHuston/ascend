core.register_globalstep(function()
    local players = core.get_connected_players()
    for _, player in pairs(players) do
        if player:get_look_vertical() <= -1.45 then
            local foundNode = false
            local foundNodePos = {x = 0, y = 0, z = 0}
            local pos = player:get_pos()
            local i = 2
            repeat
                local nodeAbove = core.get_node({x = pos.x, y = pos.y + i, z = pos.z})
                if nodeAbove.name ~= "air" then
                    foundNode = true
                    foundNodePos = {x = pos.x, y = pos.y + i, z = pos.z}
                end
                i = i + 1
            until i == 20 or foundNode
            if foundNode then
                if player:get_player_control()["zoom"] then
                    core.chat_send_player(player:get_player_name(), "Ascending")
                    player:set_pos({x = foundNodePos.x, y = foundNodePos.y + 2.5, z = foundNodePos.z})
                end
            end
        end
    end
end)