-- IcarusFieldKit_ModBar
-- A faint row of icons at the top of the screen, between the compass and the temperature: one for
-- each Icarus Field Kit mod that is running. It only reads what the mods say about themselves and
-- changes nothing in the game.
-- Settings are in IcarusFieldKit_ModBar_settings.txt in ue4ss\Mods (options.lua).

local Renamed = require("renamed")
if Renamed.oldCopyIsOn(debug.getinfo(1, "S").source:gsub("^@", ""):match("^(.*)[/\\][Ss]cripts[/\\]") or ".") then
    print("[IcarusFieldKit_ModBar] " .. Renamed.MESSAGE .. "\n")
    return
end

local OPTIONS = {
    { "FAINT", 60, "How visible the bar is, in percent: 10 to 100" },
    { "SIZE", 100, "Size of the bar in percent: 50 to 130" },
}

local Options = require("options")
local Mods = require("mods")
local Bar = require("bar")

local TICK_MS = 100             -- how often to look which mods are running

local function log(msg) print("[IcarusFieldKit_ModBar] " .. msg .. "\n") end
Options.log, Bar.log = log, log

local folder = debug.getinfo(1, "S").source:gsub("^@", ""):match("^(.*)[/\\][Ss]cripts[/\\]") or "."
local cfg = Options.load(folder, OPTIONS)
local look = {
    icons = folder .. "\\icons\\",
    faint = math.min(100, math.max(10, cfg.FAINT)) / 100,
    size = math.min(130, math.max(50, cfg.SIZE)) / 100,
}

local function valid(o) return o ~= nil and o.IsValid ~= nil and o:IsValid() end

-- The engine object lives as long as the game, so it is safe to keep. Everything else is
-- looked up again on each use, because the game frees objects on its own.
local engine = nil
local function localController()
    if not valid(engine) then engine = FindFirstOf("GameEngine") end
    if not valid(engine) then return nil end
    local ok, pc = pcall(function() return engine.GameViewport.GameInstance.LocalPlayers[1].PlayerController end)
    return ok and valid(pc) and pc or nil
end

-- The game's own HUD can be off, and then the bar goes too.
local VIS_COLLAPSED, VIS_HIDDEN = 1, 2
local function hudIsOff(pc)
    local ok, vis = pcall(function() return pc.UserInterface.HUD:GetVisibility() end)
    return ok and (vis == VIS_COLLAPSED or vis == VIS_HIDDEN)
end

-- The F2 menu of the mods shows the mouse cursor too, but there the bar stays.
local function menuIsOpen(pc)
    return pc.bShowMouseCursor == true and ModRef:GetSharedVariable("IcarusVanillaPlus.menu") ~= "1"
end

local world = nil
local function tick()
    local pc = localController()
    local w = pc and pc:GetWorld()
    local address = valid(w) and w:GetAddress() or nil
    if address ~= world then
        world = address
        Bar.forget()
    end
    if not address then return end
    -- Menus show the mouse cursor. The bar hides there, like the mods' own panels.
    if not valid(pc.Pawn) or menuIsOpen(pc) or hudIsOff(pc) then return Bar.hide() end
    Bar.show(pc, Mods.running(), look)
end

local lastError = nil
LoopInGameThreadWithDelay(TICK_MS, function()
    local ok, err = pcall(tick)
    err = not ok and tostring(err) or nil
    if err and err ~= lastError then log("error: " .. err) end
    lastError = err
end)

log("loaded")
