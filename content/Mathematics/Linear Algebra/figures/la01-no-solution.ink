# LA 01: worked example 1.6. v1 = (1,2) and v2 = (2,4) both lie on the line y = 2x (dashed),
# so every combination does. The target (1,5) is off the line: no solution.
size 2.4 2.8
window x -1.2..3.0 y -1.0..5.8
aspect equal
ticks x 1 2
ticks y 1 2 3 4 5
line -0.45,-0.9 to 2.75,5.5 dashed
arrow 0,0 to 2,4
arrow 0,0 to 1,2
point 1,5
label "$v_1$" at 0.5,1 right
label "$v_2$" at 2,4 right
label "$(1,5)$" at 1,5 right
