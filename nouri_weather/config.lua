Config = {}

-- Command om weather panel te openen
Config.Command = 'weather'

-- Permissions - welke ranks toegang hebben
Config.Permissions = {
    ['user'] = false,
    ['mod'] = false,
    ['moderator'] = false,
    ['admin'] = false,
    ['headstaff'] = true,
    ['management'] = true,
    ['beheer'] = true
}

-- Available weather types (GTA V native weather types)
Config.WeatherTypes = {
    {value = 'EXTRASUNNY', label = 'Extra Zonnig', icon = '☀️'},
    {value = 'CLEAR', label = 'Helder', icon = '🌤️'},
    {value = 'CLOUDS', label = 'Bewolkt', icon = '☁️'},
    {value = 'OVERCAST', label = 'Zwaar Bewolkt', icon = '🌥️'},
    {value = 'RAIN', label = 'Regen', icon = '🌧️'},
    {value = 'CLEARING', label = 'Opklarend', icon = '⛅'},
    {value = 'THUNDER', label = 'Onweer', icon = '⛈️'},
    {value = 'SMOG', label = 'Smog', icon = '🌫️'},
    {value = 'FOGGY', label = 'Mistig', icon = '🌁'},
    {value = 'XMAS', label = 'Sneeuw', icon = '❄️'},
    {value = 'SNOWLIGHT', label = 'Lichte Sneeuw', icon = '🌨️'},
    {value = 'BLIZZARD', label = 'Sneeuwstorm', icon = '🌨️'},
}

-- Tijd presets (24-uurs formaat)
Config.TimePresets = {
    {value = 6, label = 'Ochtend (06:00)'},
    {value = 12, label = 'Middag (12:00)'},
    {value = 18, label = 'Avond (18:00)'},
    {value = 0, label = 'Nacht (00:00)'},
}

-- Default settings
Config.DefaultWeather = 'CLEAR'
Config.DefaultTime = 12

-- Sync settings
Config.SyncInterval = 30000 -- Sync every 30 seconds (in milliseconds)
Config.FreezeTime = false -- Tijd bevriezen bij start

-- Discord Logging
Config.Discord = {
    Enabled = false,
    Webhook = '', -- Vul hier je webhook URL in
    Color = 3447003, -- Blauw
}
