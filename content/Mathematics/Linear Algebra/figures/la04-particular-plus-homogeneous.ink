# LA 04: example 4.4. The solutions of Ax = 0 form the line x + y = 0 through the origin
# (dashed); the solutions of Ax = b, x + y = 2, are the same line shifted by x_p = (2,0).
size 3.6 2.6
window x -3.6..4.8 y -2.4..3.4
aspect equal
line -2.2,2.2 to 2.1,-2.1 dashed
line -0.9,2.9 to 3.5,-1.5
arrow 0,0 to 2,0
point 2,0
arrow 2,0 to 1,1
point 1,1
label "$x_p$" at 1.0,0.05 above
label "$x+y=2$" at 3.55,-1.5 right
label "$x+y=0$" at -2.25,2.2 left
label "$t(-1,1)$" at 1.55,0.55 right
