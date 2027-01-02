-- Faction Template: Empty
-- Generic starting point for a faction mod on Custom Factions. Every value marked <...> in this folder is a placeholder.
-- How to use it: see README.md in this folder.
--
-- As shipped it is lobby-only: one placeholder faction "My Faction" appears in the lobby; launching a game with it
-- does not work (no units).

name        = "Faction Template: Empty"
version     = 1
description = "Empty template for a faction mod on Custom Factions: one placeholder faction in the lobby. Copy, rename and fill in (see README.md)."
author      = "Paul"
copyright   = ""
icon        = "/mods/factiontemplate_empty/mod_icon.png"

-- <uid>: every copy needs a new one (PowerShell: [guid]::NewGuid().ToString().ToUpper())
uid         = "D81033CD-3DE7-4B82-8829-75CDB8517683"

selectable = true
enabled    = true
exclusive  = false
ui_only    = false

-- front-end hooks (main menu, lobby), applied by Custom Factions
frontend_hookdir = '/hook_frontend'

-- game hooks (game UI, loading screen, sim), applied by the engine. The template ships only README notes for them;
-- a playable faction adds hook\lua\factions.lua (see README.md, step 4).
-- hookdir = '/hook'

requires      = { 'custom-factions' }
requiresNames = { ['custom-factions'] = 'Custom Factions' }
