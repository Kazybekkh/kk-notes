# LA 01: worked example 1.5. b = (3,2) = 1 v1 + 2 v2 with v1 = (1,0), v2 = (1,1):
# one step of v1, then two steps of v2 (dashed).
size 3.0 2.2
window x -0.4..4.0 y -0.5..2.7
aspect equal
ticks x 1 2 3
ticks y 1 2
arrow 0,0 to 1,0
arrow 0,0 to 1,1
arrow 1,0 to 2,1 dashed
arrow 2,1 to 3,2 dashed
arrow 0,0 to 3,2
label "$v_1$" at 0.5,0 below
label "$v_2$" at 0.42,0.62 left
label "$b$" at 1.6,1.15 left
label "$(3,2)$" at 3,2 right
