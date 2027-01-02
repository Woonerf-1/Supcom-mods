-- Custom Factions: AI base layouts for additional factions (field LayoutFallback, default 1 = UEF).
-- LOUD reads the tables with [factionIndex] (lua/platoon.lua line 7892, 8071); rule in FactionMap.FillLayouts.
import('/mods/customfactions/lua/factionmap.lua').FillLayouts(getfenv(1), { 'FactoryLayout', 'PowerLayout', 'MassFabLayout', 'MassStorageLayout', 'ShieldLayoutInner', 'ShieldLayout', 'SupportLayout', 'BaseDefenseLayout', 'ResourceFacility', 'EnergyAdjacency', 'MassAdjacency', 'MassAdjacencyDefense', 'T3AirStagingComplex' })
