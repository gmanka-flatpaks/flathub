local launch = "run python3 /app/plugins/syncplay/lib/syncplay/syncplayClient.py --player-path /app/bin/mpv; quit"
mp.observe_property("menu-data", "native", function(_, menu)
    if not menu or #menu == 0 then return end
    for _, item in ipairs(menu) do
        if item.cmd == launch then return end
    end
    menu[#menu + 1] = {title = "Launch Syncplay", cmd = launch}
    mp.set_property_native("menu-data", menu)
end)
