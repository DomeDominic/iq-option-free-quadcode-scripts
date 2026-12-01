instrument { name = "ALMA Cross FIXED", overlay = true }

-- Inputs
fast_period = input(9, "ALMA Fast Period", input.integer, 1)
slow_period = input(24, "ALMA Slow Period", input.integer, 1)
alma_sigma = input(6, "ALMA Sigma", input.double, 1)
alma_offset = input(0.85, "ALMA Offset", input.double, 0, 1)

ema_filter_period = input(50, "EMA Filter Period", input.integer, 1)

-- Calculations
alma_fast = alma(close, fast_period, alma_offset, alma_sigma)
alma_slow = alma(close, slow_period, alma_offset, alma_sigma)
ema_filter = ema(close, ema_filter_period)

-- Plot Lines
plot(alma_fast, "ALMA Fast", "#31E1F7", 2)
plot(alma_slow, "ALMA Slow", "#FFB100", 2)
plot(ema_filter, "EMA Filter", "#FFFFFF")

-- CROSS FIX
local prev_diff = alma_fast[1] - alma_slow[1]
local curr_diff = alma_fast - alma_slow

local cross_up = prev_diff <= 0 and curr_diff > 0
local cross_down = prev_diff >= 0 and curr_diff < 0

-- SIGNAL
local long_condition = cross_up and close > ema_filter
local short_condition = cross_down and close < ema_filter

-- Plot Arrows
plot_shape(long_condition, "BUY", shape_style.triangleup, shape_size.large, "#00FF00", shape_location.belowbar, 0, "BUY")
plot_shape(short_condition, "SELL", shape_style.triangledown, shape_size.large, "#FF0000", shape_location.abovebar, 0, "SELL")