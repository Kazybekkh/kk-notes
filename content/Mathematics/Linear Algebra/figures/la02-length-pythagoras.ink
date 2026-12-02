# LA 02: v = (3,4) is the long side of a right triangle with legs 3 and 4, so its length is 5.
size 2.4 2.8
window x -0.6..4.2 y -0.6..4.7
aspect equal
ticks x 1 2 3
ticks y 1 2 3 4
arrow 0,0 to 3,4
line 0,0 to 3,0 dashed
line 3,0 to 3,4 dashed
angle at 3,0 from 3,1 to 0,0 right
label "$3$" at 1.5,0.05 above
label "$4$" at 3.05,2 right
label "$\|v\|=5$" at 1.35,2.1 left
