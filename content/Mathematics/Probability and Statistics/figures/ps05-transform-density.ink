# PS 05: worked example 5.6, Y = X^2 for X ~ Uniform(0,1) has density
# 1/(2 sqrt y) on (0, 1): the probability piles up near 0.
size 2.8 2.2
window x 0..1.25 y 0..3.3
axes none
arrow 0,0 to 1.2375,0
arrow 0,0 to 0,3.267
line 0.25,-0.0675 to 0.25,0
label "$0.25$" at 0.25,-0.108 below
line 0.5,-0.0675 to 0.5,0
label "$0.5$" at 0.5,-0.108 below
line 1,-0.0675 to 1,0
label "$1$" at 1,-0.108 below
line -0.02009,1 to 0,1
label "$1$" at -0.03214,1 left
line -0.02009,2 to 0,2
label "$2$" at -0.03214,2 left
line -0.02009,3 to 0,3
label "$3$" at -0.03214,3 left
label "$y$" at 1.2375,0.10125 above
label "$p_Y(y)$" at 0.03616,3.267 right
shade under 1/(2*sqrt(x)) from 0.0278 to 1
curve y = 1/(2*sqrt(x)) from 0.0235 to 1
line 1,0 to 1,0.5
label "$\frac{1}{2\sqrt{y}}$" at 0.55,1.0 right
