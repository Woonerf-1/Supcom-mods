-- KI-Registrierung, siehe doc.claude\mods\T4UnitAdditions.md Abschnitt 8

UnitList = {

    T4LandExperimental1 = {
        UEF = {'uel0402', 100},         -- Rampage           (4DC)
        Seraphim = {'wsl0404', 75},     -- Yath-Yen          (BattlePack)
    },

    T4LandExperimental2 = {
        Aeon = {'UAL0402', 75},         -- Overlord          (4DC)
        UEF = {'wel0401', 75},          -- Littleman         (BattlePack)
    },

    -- Acclamator als T4-Transporter (2026-12-24). UEF hat in diesem Platz
    -- keinen eigenen Eintrag (LOUD\gamedata.entpackt\lua\lua\BuildingTemplates.lua
    -- Z. 105), 100 = immer, solange kein anderer Mod einen UEF-Eintrag dazugibt
    -- (lua\AI\altaiutilities.lua Z. 226-243 waehlt dann zufaellig).
    -- Benutzt wird sie nur vom T4-Transport-Hook (hook\lua\ai\transportutilities.lua).
    T4AirExperimental2 = {
        UEF = {'mkt0409', 100},         -- Acclamator        (eigen)
    },

    T4AADefense = {
        UEF = {'veb2302', 100},         -- Flayer II         (LOUD Unit Additions)
    },
}
