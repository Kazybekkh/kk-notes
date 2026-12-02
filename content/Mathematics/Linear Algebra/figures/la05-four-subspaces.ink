# LA 05: what a matrix does. Input space (left): the row space and the null space are
# perpendicular. x splits into x_r + x_n. A sends x and x_r to the same output Ax in the
# column space (right), sends x_n to 0, and never reaches the left null space.
size 5.2 2.6
axes none
line -1.8,-1.8 to 1.8,1.8
line -1.6,1.6 to 1.6,-1.6 dashed
angle at 0,0 from 1,1 to -1,1 right
arrow 0,0 to 1.2,1.2
arrow 0,0 to 0.6,-0.6
arrow 0,0 to 1.8,0.6
line 1.2,1.2 to 1.8,0.6 dashed
line 0.6,-0.6 to 1.8,0.6 dashed
label "$x_r$" at 1.02,1.32 left
label "$x_n$" at 0.6,-0.6 left
label "$x$" at 1.8,0.6 right
label "row space" at 1.8,1.8 right
label "null space" at -1.6,1.6 left
line 5.6,-1.4 to 8.4,1.4
line 5.8,1.2 to 8.2,-1.2 dashed
angle at 7,0 from 8,1 to 6,1 right
point 8.1,1.1
point 7,0
label "$Ax$" at 8.1,1.1 right
label "$0$" at 7,0 below
label "column space" at 8.4,1.4 right
label "left null space" at 8.2,-1.2 right
arrow 2.4,0.75 to 7.8,1.1
label "$A$" at 5.0,1.0 above
arrow 0.85,-0.75 to 6.7,-0.1
label "$A$" at 4.0,-0.4 below
