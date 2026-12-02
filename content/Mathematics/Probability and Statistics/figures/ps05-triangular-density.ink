# PS 05: worked example 5.1, p(x) = x/2 on [0, 2]. The shaded area is
# P(X <= 1) = 1/4; the whole triangle has area 1.
size 2.8 2.2
window x 0..2.5 y 0..1.25
axes none
arrow 0,0 to 2.475,0
arrow 0,0 to 0,1.2375
line 1,-0.02557 to 1,0
label "$1$" at 1,-0.04091 below
line 2,-0.02557 to 2,0
label "$2$" at 2,-0.04091 below
line -0.04018,0.5 to 0,0.5
label "$\frac{1}{2}$" at -0.06429,0.5 left
line -0.04018,1 to 0,1
label "$1$" at -0.06429,1 left
label "$x$" at 2.475,0.03835 above
label "$p(x)$" at 0.07232,1.2375 right
shade under x/2 from 0 to 1
curve y = x/2 from 0 to 2
line 2,0 to 2,1
line 1,0 to 1,0.5 dashed
label "$\frac{1}{4}$" at 0.72,0.08
label "$p(x) = \frac{x}{2}$" at 1.0,0.8 left
