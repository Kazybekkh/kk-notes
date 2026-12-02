# LA 11: worked example 11.1. The same arrow v = (3,2) on the grid of the basis b1 = (1,1),
# b2 = (1,-1) (dashed): v = 2.5 b1 + 0.5 b2, so its coordinates in that basis are (2.5, 0.5).
size 3.2 3.0
window x -1.4..4.6 y -1.4..4.3
aspect equal
axes none
line -1,1 to 1,-1 dashed
line 0,2 to 2,0 dashed
line 1,3 to 3,1 dashed
line 2,4 to 4,2 dashed
line -1,1 to 2,4 dashed
line 0,0 to 3,3 dashed
line 1,-1 to 4,2 dashed
point 0,0
arrow 0,0 to 1,1
arrow 0,0 to 1,-1
arrow 0,0 to 2.5,2.5
arrow 2.5,2.5 to 3,2
arrow 0,0 to 3,2
label "$b_1$" at 0.5,0.5 left
label "$b_2$" at 1,-1 right
label "$2.5\,b_1$" at 2.4,2.65 left
label "$v$" at 3,2 right
