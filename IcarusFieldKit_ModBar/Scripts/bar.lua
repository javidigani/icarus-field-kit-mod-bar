-- The bar, built from plain UMG widgets while the game runs. It never takes mouse clicks.

local Place = require("place")

local Bar = { log = function(_) end }

local CELL, ICON = Place.CELL, 32
local TOP, LINE_Y, TICK = 16, 36, 5      -- the line is level with the compass and the temperature
local HEIGHT = LINE_Y + TICK
local Z_IN_VIEWPORT = 4                             -- under the panels of the mods
local VIS_COLLAPSED, VIS_HIT_TEST_INVISIBLE = 1, 3
local COLOR = { R = 0.708, G = 0.791, B = 0.456, A = 1 }     -- the pale green of the game's HUD, #dbe6b4

local function valid(o) return o ~= nil and o.IsValid ~= nil and o:IsValid() end

-- The widgets of this world, or nil. The viewport keeps them alive.
local ui = nil
function Bar.forget() ui = nil end

local count = 0
local function construct(class, outer)
    count = count + 1
    local cls = StaticFindObject("/Script/UMG." .. class)
    if not valid(cls) then error("missing UMG class " .. class) end
    return StaticConstructObject(cls, outer, FName("IcarusModBar_" .. class .. "_" .. count))
end

local TOP_LEFT = { Minimum = { X = 0, Y = 0 }, Maximum = { X = 0, Y = 0 } }

local function place(panel, child, x, y, w, h)
    local slot = panel:AddChildToCanvas(child)
    slot:SetAnchors(TOP_LEFT)
    slot:SetPosition({ X = x, Y = y })
    if w then slot:SetSize({ X = w, Y = h }) else slot:SetAutoSize(true) end
    return slot
end

local function rect(tree, panel, x, y, w, h, opacity)
    local img = construct("Image", tree)
    img:SetColorAndOpacity(COLOR)
    img:SetRenderOpacity(opacity)
    place(panel, img, x, y, w, h)
end

-- A picture from the icons folder. Its place stays empty if the game can't load it.
local function picture(pc, tree, panel, file, x, opacity)
    local ok, tex = pcall(function()
        return StaticFindObject("/Script/Engine.Default__KismetRenderingLibrary"):ImportFileAsTexture2D(pc:GetWorld(), file)
    end)
    if not ok or not valid(tex) then return Bar.log("could not load " .. file) end
    local img = construct("Image", tree)
    img:SetBrushFromTexture(tex, false)     -- the widget keeps the picture alive
    img:SetRenderOpacity(opacity)
    place(panel, img, x, 0, ICON, ICON)
end

local function build(pc, mods, look)
    local outer = FindFirstOf("GameInstance")
    if not valid(outer) then outer = pc end
    local widget = construct("UserWidget", outer)
    local tree = construct("WidgetTree", widget)
    widget.WidgetTree = tree
    local root = construct("CanvasPanel", tree)
    tree.RootWidget = root
    local panel = construct("CanvasPanel", tree)
    local width = #mods * CELL
    local slot = place(root, panel, 0, TOP, width, HEIGHT)
    slot:SetAlignment({ X = 0.5, Y = 0 })
    panel:SetRenderTransformPivot({ X = 0.5, Y = 0 })

    rect(tree, panel, 0, LINE_Y, width, 1, look.faint)
    rect(tree, panel, 0, LINE_Y + 1, 1, TICK - 1, look.faint)
    rect(tree, panel, width - 1, LINE_Y + 1, 1, TICK - 1, look.faint)
    for i, name in ipairs(mods) do
        picture(pc, tree, panel, look.icons .. name .. ".png", (i - 1) * CELL + (CELL - ICON) / 2, look.faint)
    end
    widget:SetVisibility(VIS_COLLAPSED)
    widget:AddToViewport(Z_IN_VIEWPORT)
    return { widget = widget, panel = panel, slot = slot, count = #mods }
end

local function layout(pc, look)
    local lib = StaticFindObject("/Script/UMG.Default__WidgetLayoutLibrary")
    local px, scale = lib:GetViewportSize(pc), lib:GetViewportScale(pc)
    if not px or not scale or scale <= 0 or px.X <= 0 then return false end
    local width = px.X / scale
    if ui.width == width then return true end
    ui.width = width
    local middle, k = Place.fit(width, ui.count, look.size)
    ui.slot:SetPosition({ X = middle, Y = TOP })
    ui.panel:SetRenderScale({ X = k, Y = k })
    Bar.log(string.format("%d icons at %.0f of %.0f, size %.0f%%", ui.count, middle, width, k * 100))
    return true
end

-- mods: from Mods.running. look: { icons, faint, size } from the settings.
function Bar.show(pc, mods, look)
    if ui and not (valid(ui.widget) and ui.widget:IsInViewport()) then ui = nil end
    local which = table.concat(mods, " ")
    if ui and ui.which ~= which then ui.widget:RemoveFromParent(); ui = nil end
    if #mods == 0 then return end
    if not ui then
        ui = build(pc, mods, look)
        ui.which = which
        Bar.log("showing " .. which)
    end
    if not layout(pc, look) then return end
    if not ui.shown then ui.shown = true; ui.widget:SetVisibility(VIS_HIT_TEST_INVISIBLE) end
end

function Bar.hide()
    if not ui or not ui.shown then return end
    ui.shown = false
    if valid(ui.widget) then ui.widget:SetVisibility(VIS_COLLAPSED) end
end

return Bar
