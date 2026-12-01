instrument {
    name       = "SMC Levels Overlay",
    short_name = "SMC_LEVELS",
    overlay    = true
}

----------------------------------
-- SWING DETECTION
----------------------------------
swingHigh = high[2] > high[3] and high[2] > high[1]
swingLow  = low[2]  < low[3]  and low[2]  < low[1]

lastHigh = valuewhen(swingHigh, high[2], 0)
lastLow  = valuewhen(swingLow,  low[2], 0)

----------------------------------
-- STRUCTURE LEVEL LINES
----------------------------------
plot(lastHigh, "Structure High", "#00BFFF", 2)
plot(lastLow,  "Structure Low",  "#FF4D4D", 2)

----------------------------------
-- BOS
----------------------------------
bosUp   = close > lastHigh
bosDown = close < lastLow

plot_shape(bosUp, "BOS", shape_style.triangleup, shape_size.large, "#00FFFF", shape_location.belowbar, 0)
plot_shape(bosDown, "BOS", shape_style.triangledown, shape_size.large, "#FF00FF", shape_location.abovebar, 0)

----------------------------------
-- FVG MARK
----------------------------------
bullFVG = low > high[2]
bearFVG = high < low[2]

plot_shape(bullFVG, "FVG", shape_style.square, shape_size.small, "#00FF00", shape_location.belowbar, 1)
plot_shape(bearFVG, "FVG", shape_style.square, shape_size.small, "#FF0000", shape_location.abovebar, 1)

----------------------------------
-- ORDER BLOCK MARK
----------------------------------
bullOB = close[1] < open[1] and close > high[1]
bearOB = close[1] > open[1] and close < low[1]

plot_shape(bullOB, "OB", shape_style.diamond, shape_size.small, "#00AAFF", shape_location.belowbar, 1)
plot_shape(bearOB, "OB", shape_style.diamond, shape_size.small, "#FF8800", shape_location.abovebar, 1)