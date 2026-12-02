# PS 07: worked example 7.1, Sigma = diag(9, 1). Solid: 1-sigma ellipse; dashed:
# 3-sigma. (3, 0) is on the 1-sigma ellipse, (0, 3) on the 3-sigma one.
size 4.2 2.1
window x -10..10 y -3.6..4.2
aspect equal
ticks x -3 3
ticks y 3
curve x = 0+3*cos(t)-(0)*sin(t), y = 0+0*cos(t)+1*sin(t) for t 0..2*pi
curve x = 0+9*cos(t)-(0)*sin(t), y = 0+0*cos(t)+3*sin(t) for t 0..2*pi dashed
point 3,0
point 0,3
label "$d_M = 1$" at 3.3,0.25 right
label "$d_M = 3$" at 0.35,3.5 right
