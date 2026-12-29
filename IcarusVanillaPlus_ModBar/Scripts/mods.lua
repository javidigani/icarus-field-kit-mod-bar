-- What the other mods say about themselves. Each one keeps a shared variable of UE4SS up to date:
-- "key;showing;count". A mod that isn't running has none, so it gets no icon. No game calls here.

local Mods = {}

-- In the order of the bar.
local LIST = { "UpkeepBoard", "NetworkGraph", "CairnAtlas", "OrbitalNotepad", "Minimap", "BoxSorting", "BenchFetch" }

local counts = {}       -- name -> the count at the last look
local glowing = {}      -- name -> until when its icon is lit

-- Returns { { name, key, lit } } for the mods that are running. Only call it while the bar can be
-- seen: an icon that should light up while a menu is open then does so once the menu closes.
function Mods.read(now, glowSeconds)
    local list = {}
    for _, name in ipairs(LIST) do
        local text = ModRef:GetSharedVariable("IcarusVanillaPlus_" .. name .. ".bar")
        local key, showing, count = tostring(text or ""):match("^([^;]*);(%d);(%d+)$")
        if key then
            count = tonumber(count)
            if count > (counts[name] or 0) then glowing[name] = now + glowSeconds end
            counts[name] = count
            list[#list + 1] = { name = name, key = key, lit = showing == "1" or now < (glowing[name] or 0) }
        end
    end
    return list
end

return Mods
