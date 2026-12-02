# LA 01: multiples of v = (3,1) all lie on one line through the origin (dashed):
# 2v = (6,2), (1/2)v = (1.5,0.5) and -v = (-3,-1).
size 4.0 2.0
window x -4..7 y -1.8..2.8
aspect equal
ticks x 3 6
ticks y -1 1 2
line -3.9,-1.3 to 6.9,2.3 dashed
arrow 0,0 to 6,2
arrow 0,0 to 3,1
arrow 0,0 to 1.5,0.5
arrow 0,0 to -3,-1
label "$2v$" at 6,2 above
label "$v$" at 3,1 above
label "$\frac{1}{2}v$" at 1.2,0.75 left
label "$-v$" at -3,-1 below
