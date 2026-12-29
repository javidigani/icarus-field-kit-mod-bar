-- Where the bar goes, in widget units: the screen is 1080 high, whatever its resolution. The compass
-- reaches 250 to each side of the middle, and the temperature starts 300 from the right edge (both
-- measured on screenshots). No game calls here.

local Place = {}

local COMPASS, TEMPERATURE, GAP = 250, 300, 12

Place.CELL = 40         -- width of one icon with its space

-- width: of the screen. icons: how many. size: 1 for normal. Returns the middle of the bar and the
-- scale that makes it fit between the two.
function Place.fit(width, icons, size)
    local left, right = width / 2 + COMPASS, width - TEMPERATURE
    local room = right - left - 2 * GAP
    return (left + right) / 2, math.max(0.3, math.min(size, room / (icons * Place.CELL)))
end

return Place
