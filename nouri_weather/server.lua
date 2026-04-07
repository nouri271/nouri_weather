ESX = nil
ESX = exports["es_extended"]:getSharedObject()

-- Check if player has permission
function HasPermission(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    
    local group = xPlayer.getGroup()
    return Config.Permissions[group] == true
end

-- Get player name
function GetPlayerName(source)
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return "Unknown" end
    return xPlayer.getName()
end

-- Discord logging
function SendToDiscord(title, description, color)
    if not Config.Discord.Enabled or Config.Discord.Webhook == '' then return end
    
    local embed = {
        {
            ["color"] = color or Config.Discord.Color,
            ["title"] = title,
            ["description"] = description,
            ["footer"] = {
                ["text"] = "Raytrix Weather Manager - " .. os.date("%d/%m/%Y %H:%M:%S"),
            },
        }
    }

    PerformHttpRequest(Config.Discord.Webhook, function(err, text, headers) end, 'POST', json.encode({
        username = "Weather Manager",
        embeds = embed
    }), { ['Content-Type'] = 'application/json' })
end

-- Permission callback
ESX.RegisterServerCallback('nouri_weather:hasPermission', function(source, cb)
    cb(HasPermission(source))
end)

-- Get status callback
ESX.RegisterServerCallback('nouri_weather:getStatus', function(source, cb)
    -- Get actual current weather/time from vSync
    local weather, time, frozen = exports['vSync']:GetCurrentWeatherStatus()
    cb(weather or 'CLEAR', time or 12, frozen or false)
end)

-- Set weather - Execute vSync command
RegisterServerEvent('nouri_weather:setWeather')
AddEventHandler('nouri_weather:setWeather', function(weather)
    local source = source
    
    if not HasPermission(source) then
        TriggerClientEvent('chatMessage', source, '', {255,0,0}, 'Je hebt geen toegang!')
        return
    end
    
    -- Validate weather type
    local validWeather = false
    for _, w in ipairs(Config.WeatherTypes) do
        if w.value == weather then
            validWeather = true
            break
        end
    end
    
    if not validWeather then
        TriggerClientEvent('chatMessage', source, '', {255,0,0}, 'Ongeldig weer type!')
        return
    end
    
    -- Use vSync server export (direct function call, guaranteed to work)
    exports.vSync:SetCurrentWeather(weather)
    
    local playerName = GetPlayerName(source)
    
    -- Discord log
    SendToDiscord(
        "Weer Veranderd",
        "**Speler:** " .. playerName .. "\n**Nieuw Weer:** " .. weather,
        3447003
    )
    
    print("[nouri_weather] " .. playerName .. " changed weather to: " .. weather)
end)

-- Set time - Execute vSync command
RegisterServerEvent('nouri_weather:setTime')
AddEventHandler('nouri_weather:setTime', function(hour, minute)
    local source = source
    
    if not HasPermission(source) then
        TriggerClientEvent('chatMessage', source, '', {255,0,0}, 'Je hebt geen toegang!')
        return
    end
    
    -- Validate time
    hour = tonumber(hour) or 12
    minute = tonumber(minute) or 0
    
    if hour < 0 or hour > 23 then hour = 12 end
    if minute < 0 or minute > 59 then minute = 0 end
    
    local timeString = string.format("%02d:%02d", hour, minute)
    
    -- Use vSync server export (direct function call, guaranteed to work)
    exports.vSync:SetCurrentTime(hour, minute)
    
    local playerName = GetPlayerName(source)
    
    -- Discord log
    SendToDiscord(
        "Tijd Veranderd",
        "**Speler:** " .. playerName .. "\n**Nieuwe Tijd:** " .. timeString,
        3447003
    )
    
    print("[nouri_weather] " .. playerName .. " changed time to: " .. timeString)
end)

-- Freeze/unfreeze time - Execute vSync command
RegisterServerEvent('nouri_weather:freezeTime')
AddEventHandler('nouri_weather:freezeTime', function(freeze)
    local source = source
    
    if not HasPermission(source) then
        TriggerClientEvent('chatMessage', source, '', {255,0,0}, 'Je hebt geen toegang!')
        return
    end
    
    -- Use vSync server export (direct function call, guaranteed to work)
    exports.vSync:SetFreezeTime(freeze)
    
    local playerName = GetPlayerName(source)
    
    -- Discord log
    SendToDiscord(
        "Tijd " .. (freeze and "Bevroren" or "Ontdooid"),
        "**Speler:** " .. playerName .. "\n**Status:** " .. (freeze and "Bevroren" or "Ontdooid"),
        freeze and 15158332 or 5025616
    )
    
    print("[nouri_weather] " .. playerName .. " toggled freeze time")
end)

-- Initialize
print("^2[nouri_weather]^7 Resource started successfully!")
print("^2[nouri_weather]^7 Using vSync for weather and time management")
