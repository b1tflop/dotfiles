-- Monitor placement for this machine. Matched by EDID description (from
-- `hyprctl monitors`) rather than connector name, so port renumbering or
-- unplugging the second display still works cleanly.

-- Main monitor on the left.
hl.monitor({
    output   = "desc:BNQ ZOWIE XL2546X EBR1R02790SL0",
    mode     = "highres",
    position = "0x0",
    scale    = "auto",
})

-- Second monitor on the right.
hl.monitor({
    output   = "desc:HP Inc. HP 24fw 3CM9320982",
    mode     = "highres",
    position = "1920x0",
    scale    = "auto",
})
