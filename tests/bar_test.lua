-- Runs the mod against a small stand-in for the game. It can't prove anything about the real game.
-- Run from the repository's folder: lua tests/bar_test.lua
package.path = "IcarusVanillaPlus_ModBar/Scripts/?.lua;" .. package.path

local checks = 0
local function check(what, got, want)
    checks = checks + 1
    if got ~= want then error(what .. ": got " .. tostring(got) .. ", wanted " .. tostring(want), 2) end
end

-- The stand-in ------------------------------------------------------------------------------------
local W, H, SCALE = 3840, 2160, 2
local now, shared, ticker, logs, loads = 100, {}, nil, {}, 0
os.clock = function() return now end
print = function(s) logs[#logs + 1] = s end
FText = function(s) return s end
FName = function(s) return s end
ModRef = { GetSharedVariable = function(_, name) return shared[name] end }

local viewport = {}
local Widget = {}
Widget.__index = function(o, k)
    if Widget[k] then return Widget[k] end
    local set = type(k) == "string" and k:match("^Set(%u.*)")
    if set then return function(self, v) rawset(self, set, v) end end
    error("the stand-in has no " .. tostring(k) .. " on " .. tostring(rawget(o, "class")))
end
function Widget:IsValid() return true end
function Widget:AddToViewport(z) self.z = z; viewport[self] = true end
function Widget:RemoveFromParent() viewport[self] = nil end
function Widget:IsInViewport() return viewport[self] == true end
function Widget:SetBrushFromTexture(t) self.file = t.file end
function Widget:AddChildToCanvas(child)
    local slot = setmetatable({ class = "Slot", child = child }, Widget)
    self.kids = rawget(self, "kids") or {}
    self.kids[#self.kids + 1] = slot
    child.slot = slot
    return slot
end
StaticConstructObject = function(cls) return setmetatable({ class = cls.name, Font = rawget({}, 1) }, Widget) end
StaticFindObject = function(path)
    if path:find("KismetRendering") then
        return { IsValid = function() return true end, ImportFileAsTexture2D = function(_, _, file)
            loads = loads + 1
            local f = assert(io.open((file:gsub("\\", "/")), "rb"), "no picture " .. file)
            f:close()
            return { file = file, IsValid = function() return true end }
        end }
    elseif path:find("WidgetLayoutLibrary") then
        return { GetViewportSize = function() return { X = W, Y = H } end, GetViewportScale = function() return SCALE end }
    end
    return { name = path:match("([^.]+)$"), IsValid = function() return true end }
end
local worldId = 1
local pc = { Pawn = setmetatable({}, Widget), bShowMouseCursor = false, IsValid = function() return true end }
function pc:GetWorld() return { IsValid = function() return true end, GetAddress = function() return worldId end } end
local hudVis = 3
pc.UserInterface = { HUD = { GetVisibility = function() return hudVis end } }
FindFirstOf = function(name)
    if name == "GameEngine" then
        return { IsValid = function() return true end, GameViewport = { GameInstance = { LocalPlayers = { { PlayerController = pc } } } } }
    end
    return setmetatable({ class = name }, Widget)
end
LoopInGameThreadWithDelay = function(_, fn) ticker = fn end

dofile("IcarusVanillaPlus_ModBar/Scripts/main.lua")
local function tick() now = now + 0.1; ticker() end
local function bar() local n, w = 0, nil; for v in pairs(viewport) do n, w = n + 1, v end; check("one bar at most", n <= 1, true); return w end
local function panel() return bar().WidgetTree.RootWidget.kids[1] end
local function seen()
    local out = {}
    for _, slot in ipairs(panel().child.kids) do
        local file = rawget(slot.child, "file")
        if file then out[#out + 1] = file:match("([^\\]+)%.png$") end
    end
    return table.concat(out, " ")
end

-- The tests ---------------------------------------------------------------------------------------
tick()
check("no mods, no bar", bar(), nil)

-- Today's mods, and an older version that still tells its key and that it is showing something.
shared["IcarusVanillaPlus_UpkeepBoard.bar"] = ";0;0"
shared["IcarusVanillaPlus_Minimap.bar"] = "F8;1;0"
tick()
check("only running mods", seen(), "UpkeepBoard Minimap")
check("shown", bar().Visibility, 3)

for _, name in ipairs({ "NetworkGraph", "CairnAtlas", "OrbitalNotepad", "BoxSorting", "BenchFetch" }) do
    shared["IcarusVanillaPlus_" .. name .. ".bar"] = ";0;0"
end
tick()
local ALL = "UpkeepBoard NetworkGraph CairnAtlas OrbitalNotepad Minimap BoxSorting BenchFetch"
check("all seven, in order", seen(), ALL)
check("16:9: middle of the gap", panel().Position.X, 1415)
check("16:9: full size", panel().child.RenderScale.X, 1)
local before = loads
shared["IcarusVanillaPlus_BenchFetch.bar"] = ";0;1"
tick(); tick()
check("nothing is drawn again", loads, before)

pc.bShowMouseCursor = true; tick()
check("hidden in menus", bar().Visibility, 1)
shared["IcarusVanillaPlus.menu"] = "1"; tick()
check("but not in the F2 menu", bar().Visibility, 3)
shared["IcarusVanillaPlus.menu"], pc.bShowMouseCursor = "0", false; tick()

hudVis = 1; tick(); check("hidden with the game's HUD", bar().Visibility, 1)
hudVis = 3; tick(); check("back with it", bar().Visibility, 3)

viewport = {}; worldId = 2; tick()
check("built again in a new world", seen(), ALL)

local Place = require("place")
for name, w in pairs({ ["16:9"] = 1920, ["16:10"] = 1728, ["21:9"] = 2520, ["4:3"] = 1440 }) do
    local middle, k = Place.fit(w, 7, 1)
    local half = 7 * Place.CELL * k / 2
    check(name .. " clear of the compass", middle - half >= w / 2 + 250 + 11.9, true)
    check(name .. " clear of the temperature", middle + half <= w - 300 - 11.9, true)
    if name ~= "4:3" then check(name .. " full size", k, 1) end
end
for _, line in ipairs(logs) do check("no errors: " .. line, line:find("error") or line:find("could not"), nil) end
io.write("bar: ok, " .. checks .. " checks passed\n")
