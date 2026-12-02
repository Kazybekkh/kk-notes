# LA 07: orientation. Left: a rotation keeps the turn from the image of e1 (solid) to the image of
# e2 (dashed) anticlockwise, det = +1. Right: reflection across the x-axis makes it clockwise, det = -1.
size 4.4 2.0
axes none
line -0.3,0 to 1.6,0
line 0,-1.3 to 0,1.6
arrow 0,0 to 0.86603,0.5
arrow 0,0 to -0.5,0.86603 dashed
angle at 0,0 from 0.86603,0.5 to -0.5,0.86603
label "rotation" at 0.6,-1.4 below
line 3.3000000000000003,0 to 5.2,0
line 3.6,-1.3 to 3.6,1.6
arrow 3.6,0 to 4.6,0
arrow 3.6,0 to 3.6,-1 dashed
angle at 3.6,0 from 3.6,-1 to 4.6,0
label "reflection" at 4.2,-1.4 below
