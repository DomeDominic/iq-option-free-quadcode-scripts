instrument {
    name = 'Sniper Strategy Clean',
    short_name = 'SNIPER_V2',
    icon = 'indicators:Fractal',
    overlay = true
}

input_group {
    "Settings",
    colorCall = input { default = "#00FF00", type = input.color },
    colorPut = input { default = "#FF0000", type = input.color }
}

local o1 = open[1]
local c1 = close[1]
local o2 = open[2]
local c2 = close[2]
local o3 = open[3]
local c3 = close[3]

local sniperCall = (o3 < c3) and (o2 < c2) and (o1 > c1) and (c1 > o2) and (o1 > o2) and (open < close)

local sniperPut = (o3 > c3) and (o2 > c2) and (o1 < c1) and (c1 < o2) and (o1 < o2) and (open > close)

plot_shape(sniperCall,
    "CALL",
    shape_style.arrowup,
    shape_size.huge,
    colorCall,
    shape_location.belowbar,
    0,
    "BUY",
    colorCall
)

plot_shape(sniperPut,
    "PUT",
    shape_style.arrowdown,
    shape_size.huge,
    colorPut,
    shape_location.abovebar,
    0,
    "SELL",
    colorPut
)
