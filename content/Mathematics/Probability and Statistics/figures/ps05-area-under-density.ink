# PS 05: P(a <= X <= b) is the area under the density between a and b
size 3.8 2.0
window x -3.4..3.7 y 0..0.5
axes none
arrow -3.4,0 to 3.629,0
arrow -3.2,0 to -3.2,0.495
line -0.6,-0.01125 to -0.6,0
label "$a$" at -0.6,-0.018 below
line 1.3,-0.01125 to 1.3,0
label "$b$" at 1.3,-0.018 below
label "$x$" at 3.629,0.01688 above
label "$p(x)$" at -3.04866,0.495 right
shade under exp(-x^2/2)/sqrt(2*pi) from -0.6 to 1.3
curve y = exp(-x^2/2)/sqrt(2*pi) from -3.2 to 3.4
line -0.6,0 to -0.6,0.33322
line 1.3,0 to 1.3,0.17137
label "$P(a \leq X \leq b)$" at 0.35,0.12
