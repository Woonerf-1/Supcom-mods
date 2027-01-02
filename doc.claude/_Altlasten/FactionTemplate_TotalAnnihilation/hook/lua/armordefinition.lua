-- Damage types of SCTA that LOUD's armour does not list: TASpec (30 SCTA weapons) and DGun (8).
-- Without an entry the engine uses the multiplier 1.0 (Moho::Unit::GetArmorMult, 0x006A9E10), so e.g. the D-Gun would
-- hit commanders and structures with full damage. The multipliers are SCTA's (hook/lua/armordefinition.lua) for the
-- armour types LOUD has; existing LOUD entries are never changed, only missing damage types are added.

do
    local add = {
        Default      = { 'TASpec 0.3', 'DGun 1.0' },
        Normal       = { 'TASpec 0.3', 'DGun 1.0' },
        Light        = { 'TASpec 1.0', 'DGun 1.0' },
        Commander    = { 'TASpec 0.3', 'DGun 0.2' },
        Structure    = { 'TASpec 0.3', 'DGun 0.2' },
        Experimental = { 'TASpec 1.0', 'DGun 1.0' },
    }
    for _, row in armordefinition do
        local extra = type(row) == 'table' and add[row[1]]
        if extra then
            local have = {}
            for i = 2, table.getn(row) do
                have[string.gsub(row[i], '%s.*$', '')] = true
            end
            for _, entry in extra do
                if not have[string.gsub(entry, '%s.*$', '')] then
                    table.insert(row, entry)
                end
            end
        end
    end
end
