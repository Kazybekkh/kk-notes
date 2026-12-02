# PS 03: CDF of the number of heads in two flips: a staircase that jumps
# at 0, 1, 2 (filled dot = value taken, open dot = value approached)
size 3.2 2.0
window x -1.2..3.4 y 0..1.18
axes none
arrow -1.2,0 to 3.354,0
arrow -1,0 to -1,1.1682
line 0,-0.02655 to 0,0
label "$0$" at 0,-0.04248 below
line 1,-0.02655 to 1,0
label "$1$" at 1,-0.04248 below
line 2,-0.02655 to 2,0
label "$2$" at 2,-0.04248 below
line -1.06469,0.25 to -1,0.25
label "$\frac{1}{4}$" at -1.1035,0.25 left
line -1.06469,0.75 to -1,0.75
label "$\frac{3}{4}$" at -1.1035,0.75 left
line -1.06469,1 to -1,1
label "$1$" at -1.1035,1 left
label "$x$" at 3.354,0.03982 above
label "$F(x)$" at -0.88356,1.1682 right
line -1,0 to 0,0
line 0,0.25 to 1,0.25
line 1,0.75 to 2,0.75
line 2,1 to 3.1,1
point 0,0.25
point 1,0.75
point 2,1
point 0,0 open
point 1,0.25 open
point 2,0.75 open
