# PS 07: worked example 7.2, Sigma = [[2, 1], [1, 2]]. 1-sigma (solid) and
# 2-sigma (dashed) ellipses; half-axes sqrt(3) along (1, 1) and 1 along (1, -1).
size 3.0 3.0
window x -3.6..3.6 y -3.6..3.6
aspect equal
ticks x -2 2
ticks y -2 2
curve x = 0+1.22474*cos(t)-(0.70711)*sin(t), y = 0+1.22474*cos(t)+0.70711*sin(t) for t 0..2*pi
curve x = 0+2.44949*cos(t)-(1.41421)*sin(t), y = 0+2.44949*cos(t)+1.41421*sin(t) for t 0..2*pi dashed
arrow 0,0 to 1.22474,1.22474
arrow 0,0 to 0.70711,-0.70711
label "$\sqrt{3}$" at 0.42,0.78 left
label "$1$" at 0.52,-0.22 right
