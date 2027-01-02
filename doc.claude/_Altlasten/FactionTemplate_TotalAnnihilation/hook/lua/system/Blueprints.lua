-- Load the two commanders of SCTA (ARMCOM, CORCOM), their projectiles and SCTA's effect blueprints, without
-- activating SCTA itself (its other hooks are written for FAF). SCTA must be installed as LOUD\usermods\SCTA-master;
-- its folder is mounted whether the mod is active or not, so its scripts, meshes and textures are found.
--
-- LOUD loads mod blueprints only from active mods (lua/system/Blueprints.lua LoadBlueprints, line 1265-1323).
-- ExtractAllMeshBlueprints (line 420) is the first global function LoadBlueprints calls after loading
-- (line 1331); the files are loaded just before it, so mesh extraction, ModBlueprints and registration see them.
-- Nothing is loaded if SCTA is missing, or if SCTA is active itself (then its blueprints are there already).

local TA_SCTA = '/mods/scta-master'
local TA_FILES = {
    '/units/armcom/armcom_unit.bp',
    '/units/corcom/corcom_unit.bp',
}
local TA_DIRS = {
    '/projectiles/armcomlaser',
    '/projectiles/corcomlaser',
    '/projectiles/arm_disintegrator',
    '/effects',
}
local TA_loaded = false

local TA_OldExtractAllMeshBlueprints = ExtractAllMeshBlueprints

function ExtractAllMeshBlueprints()
    if not TA_loaded then
        TA_loaded = true
        local have = original_blueprints and original_blueprints.Unit and original_blueprints.Unit['armcom']
        if have then
            LOG('Total Annihilation template: SCTA commanders already loaded (SCTA active)')
        elseif not DiskGetFileInfo(TA_SCTA .. '/mod_info.lua') then
            WARN('Total Annihilation template: SCTA not found as usermods\\SCTA-master, ARM/CORE have no commander')
        else
            local count = 0
            for _, f in TA_FILES do
                if DiskGetFileInfo(TA_SCTA .. f) then
                    safecall('loading blueprint ' .. TA_SCTA .. f, doscript, TA_SCTA .. f)
                    count = count + 1
                else
                    WARN('Total Annihilation template: missing ' .. TA_SCTA .. f)
                end
            end
            for _, dir in TA_DIRS do
                for _, file in DiskFindFiles(TA_SCTA .. dir, '*.bp') do
                    safecall('loading blueprint ' .. file, doscript, file)
                    count = count + 1
                end
            end
            LOG('Total Annihilation template: loaded ' .. count .. ' blueprints from SCTA')
        end
    end
    TA_OldExtractAllMeshBlueprints()
end
