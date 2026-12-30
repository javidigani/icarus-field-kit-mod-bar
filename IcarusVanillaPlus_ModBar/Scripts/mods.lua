-- Which of the other mods are running. Each one sets a shared variable of UE4SS when it starts. A
-- mod that isn't running has none, so it gets no icon. No game calls here.

local Mods = {}

-- In the order of the bar.
local LIST = { "UpkeepBoard", "NetworkGraph", "CairnAtlas", "OrbitalNotepad", "Minimap", "BoxSorting", "BenchFetch" }

function Mods.running()
    local list = {}
    for _, name in ipairs(LIST) do
        if ModRef:GetSharedVariable("IcarusVanillaPlus_" .. name .. ".bar") then list[#list + 1] = name end
    end
    return list
end

return Mods
