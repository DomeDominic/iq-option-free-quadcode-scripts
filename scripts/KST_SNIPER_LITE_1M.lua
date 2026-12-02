----------------------------------------------------------
-- KST SNIPER LITE (1M) – NO CANDLE FILTER
----------------------------------------------------------

instrument {
    name       = "KST SNIPER LITE 1M",
    short_name = "KST_SNIPER_L",
    overlay    = true,
    icon       = "indicators:Momentum"
}

----------------------------------------------------------
-- FAST KST (1M)
----------------------------------------------------------
roc1, roc2, roc3, roc4 = 2, 3, 5, 7
sma1, sma2, sma3, sma4 = 2, 2, 3, 3
signalPeriod = 2

local function ROC(src, period)
    return (src - src[period]) / src[period] * 100
end

roc_1 = sma(ROC(close, roc1), sma1)
roc_2 = sma(ROC(close, roc2), sma2)
roc_3 = sma(ROC(close, roc3), sma3)
roc_4 = sma(ROC(close, roc4), sma4)

kst = roc_1 + roc_2*2 + roc_3*3 + roc_4*4
kst_signal = sma(kst, signalPeriod)

----------------------------------------------------------
-- MOMENTUM TURN
----------------------------------------------------------
kstTurnUp   = kst > kst[1] and kst[1] < kst[2]
kstTurnDown = kst < kst[1] and kst[1] > kst[2]

----------------------------------------------------------
-- MOMENTUM EXPANSION
----------------------------------------------------------
momentumUp   = (kst - kst[1]) > 0.2
momentumDown = (kst[1] - kst) > 0.2

----------------------------------------------------------
-- VOLATILITY FILTER
----------------------------------------------------------
volatility = stdev(close, 5) > stdev(close, 20) * 0.85

----------------------------------------------------------
-- ZONE FILTER
----------------------------------------------------------
buyZone  = kst < -1
sellZone = kst > 1

----------------------------------------------------------
-- FINAL SIGNAL
----------------------------------------------------------
buySignal  = kstTurnUp   and momentumUp   and volatility and buyZone
sellSignal = kstTurnDown and momentumDown and volatility and sellZone

----------------------------------------------------------
-- ARROWS
----------------------------------------------------------
plot_shape(buySignal, "BUY", shape_style.arrowup, shape_size.large, "#00FF00", shape_location.belowbar, 0, "BUY")
plot_shape(sellSignal, "SELL", shape_style.arrowdown, shape_size.large, "#FF0000", shape_location.abovebar, 0, "SELL")