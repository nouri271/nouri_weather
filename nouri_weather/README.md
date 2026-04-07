Met trots presenteer ik een professioneel Weather Manager systeem voor FiveM servers, ontwikkeld door Raytrix. Een krachtig weersysteem waarmee staff members volledige controle hebben over het weer en tijd via een moderne, intuïtieve UI.

**Algemene informatie**

12 verschillende weer types met visuele iconen
Real-time synchronisatie voor alle spelers op de server
Handmatige tijd instelling met uur en minuut precisie
Tijd bevriezen functionaliteit voor events en cinematics
Moderne NUI interface met dark blue gradient premium theme
Permission-based toegang met configureerbare ranks
Discord webhook logging voor alle weer en tijd wijzigingen
Direct klaar voor gebruik

**Features**

Weather Control System - Professioneel dashboard met 12 weer types inclusief visuele iconen voor elke weer conditie
Time Management - Vier snelle presets (Ochtend, Middag, Avond, Nacht) plus handmatige tijd instelling met uur/minuut
Time Freeze Toggle - Bevriest tijd voor events, screenshots of cinematics met één klik
Real-time Status Display - Live weergave van huidig weer en tijd onderaan het panel
Sync Mechanisme - Automatische synchronisatie zorgt dat alle spelers dezelfde weer en tijd ervaren
Permission System - Configureerbare toegang per staff rank met meerdere permission levels
Discord Integration - Optionele webhook logging met gedetailleerde informatie over wie wat heeft aangepast
Performance Optimized - Lichtgewicht design met minimale impact op server prestaties

**Installatie**

Plaats nouri_weather in je resources folder, configureer de permissions in config.lua, voeg optioneel je Discord webhook toe voor logging, voeg de resource toe aan je server.cfg en start je server. Gebruik /weather om het panel te openen.

**Prijs**

Gratis - Open Source

Om dit product te claimen dien je een support ticket te openen.

**Configuratie**

### Config.lua

```lua
-- Command om weather panel te openen
Config.Command = 'weather'

-- Permissions configuratie
Config.Permissions = {
    ['user'] = false,
    ['headstaff'] = true,
    ['management'] = true,
    ['beheer'] = true
}

-- Discord Logging
Config.Discord = {
    Enabled = false,
    Webhook = '', -- Vul je webhook URL in
}
```

### Beschikbare Weer Types
- Extra Zonnig (EXTRASUNNY)
- Helder (CLEAR)
- Bewolkt (CLOUDS)
- Zwaar Bewolkt (OVERCAST)
- Regen (RAIN)
- Opklarend (CLEARING)
- Onweer (THUNDER)
- Smog (SMOG)
- Mistig (FOGGY)
- Sneeuw (XMAS)
- Lichte Sneeuw (SNOWLIGHT)
- Sneeuwstorm (BLIZZARD)

### Tijd Presets
- Ochtend (06:00)
- Middag (12:00)
- Avond (18:00)
- Nacht (00:00)

Of gebruik de handmatige tijd instelling voor een specifieke tijd.

## Screenshots

De UI is compact en gecentreerd op het scherm, met een mooie blue gradient die past bij de andere Raytrix resources zoals raytrix_playergoal en raytrix_wapenwinkel.

## Dependencies

- **es_extended** (ESX Framework)

## Support

Voor vragen of problemen, neem contact op met Raytrix Development.

## Changelog

### Version 1.0.0
- Initiële release
- Weather manager met 12 weer types
- Tijd beheer met presets en handmatige instelling
- Tijd bevriezen functionaliteit
- Permissions systeem
- Discord logging ondersteuning
- Automatische synchronisatie

## Licentie

© 2024 Raytrix Development. Alle rechten voorbehouden.
