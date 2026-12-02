# LA 02: worked example 2.11. The vectors orthogonal to (2,3) form the line y = -(2/3)x (dashed),
# all the multiples of (3,-2).
size 2.8 2.6
window x -3.6..3.8 y -2.8..3.6
aspect equal
ticks x -3 3
ticks y -2 3
line -3.5,2.3333 to 3.6,-2.4 dashed
arrow 0,0 to 2,3
arrow 0,0 to 3,-2
angle at 0,0 from 3,-2 to 2,3 right
label "$(2,3)$" at 2,3 right
label "$(3,-2)$" at 2.75,-2.35 left
