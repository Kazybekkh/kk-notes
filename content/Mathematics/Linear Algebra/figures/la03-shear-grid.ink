# LA 03: the shear H = [[1,1],[0,1]] maps the square grid (dashed) to a grid of
# parallelograms (solid). The origin stays put and straight lines stay straight.
size 3.6 2.4
window x -0.4..6.4 y -0.4..3.4
aspect equal
axes none
line 0,0 to 3,0 dashed
line 0,0 to 0,3 dashed
line 0,1 to 3,1 dashed
line 1,0 to 1,3 dashed
line 0,2 to 3,2 dashed
line 2,0 to 2,3 dashed
line 0,3 to 3,3 dashed
line 3,0 to 3,3 dashed
line 0,0 to 3,0
line 0,0 to 3,3
line 1,1 to 4,1
line 1,0 to 4,3
line 2,2 to 5,2
line 2,0 to 5,3
line 3,3 to 6,3
line 3,0 to 6,3
arrow 0,0 to 1,0
arrow 0,0 to 1,1
point 0,0
label "$He_1$" at 0.6,0 below
label "$He_2$" at 0.5,0.72 left
