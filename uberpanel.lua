addon.name    = 'uberpanel';
addon.author  = 'Maestrel';
addon.version = '1.0';
addon.desc    = 'Custom menu for quick commands';

require('common');
local imgui = require('imgui');

-- Button configuration (content loaded from zones.lua)
local zones_path = string.format('%szones.lua', addon.path);
local zones = dofile(zones_path);

if (zones) then
    print(string.format('Uberpanel: Loaded %d zones.', #zones));
else
    print('Uberpanel: Failed to load zones!');
end

-- Menu state (open/closed)
local show_main_menu = { true };

-- Command to toggle the menu
ashita.events.register('command', 'uberpanel_command', function (e)
    if (e.command == nil) then return; end
    local args = e.command:args();
    if (#args == 0 or args[1] ~= '/uberpanel') then
        return false;
    end
    
    e.blocked = true;
    show_main_menu[1] = not show_main_menu[1];
    return true;
end);

-- Rendering function
ashita.events.register('d3d_present', 'uberpanel_render', function()
    -- Check if menu should be shown
    if (not show_main_menu[1]) then
        return;
    end

    -- Start window
    -- Use imgui.ImGuiWindowFlags_AlwaysAutoResize if available, otherwise 64
    local flags = 64;
    if (imgui.ImGuiWindowFlags_AlwaysAutoResize) then
        flags = imgui.ImGuiWindowFlags_AlwaysAutoResize;
    end
    if (imgui.Begin('Quick Commands', show_main_menu, flags)) then
        
        if (zones == nil) then
            imgui.Text('Error: zones.lua not loaded.');
        elseif (imgui.BeginTabBar('ZonesTabBar', 0)) then
            for _, zone in ipairs(zones) do
                if (imgui.BeginTabItem(zone.name)) then
                    
                    -- Sub-zones case (nested tabs)
                    if (zone.sub_zones) then
                        if (imgui.BeginTabBar(zone.name .. '_TabBar', 0)) then
                            for _, subzone in ipairs(zone.sub_zones) do
                                if (imgui.BeginTabItem(subzone.name)) then
                                    if (subzone.buttons) then
                                        for _, btn in ipairs(subzone.buttons) do
                                            -- Force label to string to avoid crash
                                            if (imgui.Button(tostring(btn.label))) then
                                                -- Debug: print command to console
                                                if (btn.command) then
                                                    print('Uberpanel executing: ' .. tostring(btn.command));
                                                    -- Use -1 for addon commands
                                                    AshitaCore:GetChatManager():QueueCommand(-1, btn.command);
                                                else
                                                    print('Uberpanel error: command is nil');
                                                end
                                            end
                                        end
                                    end
                                    imgui.EndTabItem();
                                end
                            end
                            imgui.EndTabBar();
                        end

                    -- Standard case (direct buttons)
                    elseif (zone.buttons) then
                        for _, btn in ipairs(zone.buttons) do
                            -- Force label to string to avoid crash
                            if (imgui.Button(tostring(btn.label))) then
                                -- Debug: print command to console
                                if (btn.command) then
                                    print('Uberpanel executing: ' .. tostring(btn.command));
                                    -- Use -1 for addon commands
                                    AshitaCore:GetChatManager():QueueCommand(-1, btn.command);
                                else
                                    print('Uberpanel error: command is nil');
                                end
                            end
                        end
                    end
                    
                    imgui.EndTabItem();
                end
            end
            imgui.EndTabBar();
        end
    end
    imgui.End();
end);