# PS 05: worked example 5.3, wait ~ Uniform(0, 10) minutes.
# P(wait <= 3) = 3/10 is the shaded area.
size 3.4 1.7
window x -0.6..12.3 y 0..0.145
axes none
arrow -0.6,0 to 12.171,0
arrow -0.4,0 to -0.4,0.14355
line 0,-0.00384 to 0,0
label "$0$" at 0,-0.00614 below
line 3,-0.00384 to 3,0
label "$3$" at 3,-0.00614 below
line 10,-0.00384 to 10,0
label "$10$" at 10,-0.00614 below
line -0.57074,0.1 to -0.4,0.1
label "$\frac{1}{10}$" at -0.67318,0.1 left
label "wait" at 12.171,0.00576 above
label "$p(x)$" at -0.09268,0.14355 right
polygon 0,0 3,0 3,0.1 0,0.1 filled
line 0,0.1 to 10,0.1
line 0,0 to 0,0.1
line 10,0 to 10,0.1
label "$\frac{3}{10}$" at 1.5,0.03
