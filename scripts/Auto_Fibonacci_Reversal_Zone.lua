instrument {
    name = "Auto Fibonacci Reversal Zones",
    short_name = "AUTO_FIBO",
    overlay = true
}

------------------------------------------------
-- INPUT
------------------------------------------------
input_group {
    "Swing Detection",
    lookback = input(50, "Swing Lookback", input.integer, 10, 200)
}

------------------------------------------------
-- FIND SWING HIGH / LOW
------------------------------------------------
swingHigh = highest(high, lookback)
swingLow  = lowest(low, lookback)

range = swingHigh - swingLow

------------------------------------------------
-- FIB LEVELS
------------------------------------------------
fib38 = swingHigh - range * 0.382
fib50 = swingHigh - range * 0.500
fib62 = swingHigh - range * 0.618

------------------------------------------------
-- PLOT FIB LINES
------------------------------------------------
plot(fib38, "Fib 38.2", "orange", 1)
plot(fib50, "Fib 50", "yellow", 1)
plot(fib62, "Fib 61.8", "red", 1)

------------------------------------------------
-- HIGHLIGHT ZONE
------------------------------------------------
fill(fib38, fib62, "Fibo Zone", "rgba(255,165,0,0.08)")