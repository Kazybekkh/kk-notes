# PS 07: worked example 7.6. 1- and 2-sigma ellipses of Sigma = [[2, 1], [1, 2]].
# Observing X2 = 2 restricts attention to the horizontal line; on it, X1 has
# conditional mean 1 (dashed: the line x1 = x2/2 of conditional means) and variance 1.5.
size 3.2 3.0
window x -3.8..4.4 y -3.6..3.9
aspect equal
axes none
arrow -3.8,0 to 4.318,0
arrow 0,-3.6 to 0,3.825
label "$x_1$" at 4.318,0.16875 above
label "$x_2$" at 0.20756,3.825 right
curve x = 0+1.22474*cos(t)-(0.70711)*sin(t), y = 0+1.22474*cos(t)+0.70711*sin(t) for t 0..2*pi
curve x = 0+2.44949*cos(t)-(1.41421)*sin(t), y = 0+2.44949*cos(t)+1.41421*sin(t) for t 0..2*pi
line -3.6,2 to 3.9,2
line -1.75,-3.5 to 1.9,3.8 dashed
point 1,2
label "$x_2 = 2$" at -2.9,2.08
label "$\mu_{1|2} = 1$" at 1.12,1.72 right
