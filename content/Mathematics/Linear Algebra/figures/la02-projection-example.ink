# LA 02: worked example 2.16. Projecting b = (1,2) onto a = (1,1) gives p = (1.5,1.5);
# the leftover e = (-0.5,0.5) (dashed) is perpendicular to a.
size 2.6 2.6
window x -0.4..2.6 y -0.4..2.6
aspect equal
ticks x 1 2
ticks y 1 2
line -0.3,-0.3 to 2.5,2.5 dashed
arrow 0,0 to 1,1
arrow 0,0 to 1,2
arrow 0,0 to 1.5,1.5
arrow 1.5,1.5 to 1,2 dashed
angle at 1.5,1.5 from 1,2 to 0,0 right
label "$a$" at 0.6,0.55 below
label "$b$" at 0.45,1.0 left
label "$p$" at 1.62,1.3 right
label "$e$" at 1.3,1.85 above
