ESX = nil
local isMenuOpen = false

-- Initialize ESX
Citizen.CreateThread(function()
    while ESX == nil do
        ESX = exports["es_extended"]:getSharedObject()
        Citizen.Wait(100)
    end
end)

-- Register command to open weather panel
RegisterCommand(Config.Command, function()
    ESX.TriggerServerCallback('nouri_weather:hasPermission', function(hasPermission)
        if hasPermission then
            openWeatherPanel()
        else
            ESX.ShowNotification('~r~Je hebt geen toegang tot het weather panel!')
        end
    end)
end, false)

-- Chat suggestion
TriggerEvent('chat:addSuggestion', '/' .. Config.Command, 'Open het Weather Manager Panel')

-- Open weather panel
function openWeatherPanel()
    if isMenuOpen then return end
    
    isMenuOpen = true
    SetNuiFocus(true, true)
    
    -- Get current status from server
    ESX.TriggerServerCallback('nouri_weather:getStatus', function(weather, hour, frozen)
        SendNUIMessage({
            action = 'openPanel',
            weather = weather,
            time = hour,
            frozen = frozen,
            config = {
                weatherTypes = Config.WeatherTypes,
                timePresets = Config.TimePresets
            }
        })
    end)
end

-- Close weather panel
function closeWeatherPanel()
    if not isMenuOpen then return end
    
    isMenuOpen = false
    SetNuiFocus(false, false)
    
    SendNUIMessage({
        action = 'closePanel'
    })
end

-- NUI Callbacks
RegisterNUICallback('closePanel', function(data, cb)
    print("[nouri_weather] Close button clicked!")
    closeWeatherPanel()
    cb('ok')
end)

RegisterNUICallback('setWeather', function(data, cb)
    print("[nouri_weather] Weather change requested: " .. tostring(data.weather))
    -- Send to server to execute as console (bypasses vSync's hardcoded admin list)
    TriggerServerEvent('nouri_weather:setWeather', data.weather)
    cb('ok')
end)

RegisterNUICallback('setTime', function(data, cb)
    print("[nouri_weather] Time change requested: " .. tostring(data.hour) .. ":" .. tostring(data.minute))
    -- Send to server to execute as console
    TriggerServerEvent('nouri_weather:setTime', data.hour, data.minute)
    cb('ok')
end)

RegisterNUICallback('freezeTime', function(data, cb)
    print("[nouri_weather] Freeze time requested: " .. tostring(data.freeze))
    -- Send to server to execute as console
    TriggerServerEvent('nouri_weather:freezeTime', data.freeze)
    cb('ok')
end)

RegisterNUICallback('setTimePreset', function(data, cb)
    print("[nouri_weather] Time preset requested: " .. tostring(data.hour))
    -- Send to server to execute as console
    TriggerServerEvent('nouri_weather:setTime', data.hour, 0)
    cb('ok')
end)
