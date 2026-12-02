# DM 07: five points in a unit square, split into four half-size squares.
# Two points must share a small square, so they are at most sqrt(2)/2 apart.
size 2.4 2.4
polygon 0,0 1,0 1,1 0,1
line 0.5,0 to 0.5,1 dashed
line 0,0.5 to 1,0.5 dashed
line 0.5,0.5 to 1,1
point 0.15,0.3
point 0.3,0.8
point 0.62,0.7
point 0.85,0.88
point 0.75,0.2
label "$\frac{\sqrt{2}}{2}$" at 0.8,0.66 right
label "$1$" at 0.25,-0.04 below
label "$1$" at -0.04,0.25 left
