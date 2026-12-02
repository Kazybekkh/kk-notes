# PS 06: worked example 6.4. Left: one-sd ellipse of (X, Y) with variances 1 and 4,
# independent (axis-aligned). Right: (u, v) = (X + Y, X - Y) has covariance
# [[5, -3], [-3, 5]]: the ellipse tilts, so u and v are negatively correlated.
size 4.6 2.3
axes none
aspect equal
arrow -2.7,0 to 2.7,0
arrow 0,-2.7 to 0,2.7
arrow 4.3,0 to 9.7,0
arrow 7,-2.7 to 7,2.7
curve x = 0+0*cos(t)-(1)*sin(t), y = 0+2*cos(t)+0*sin(t) for t 0..2*pi
curve x = 7+2*cos(t)-(-1)*sin(t), y = 0+-2*cos(t)+1*sin(t) for t 0..2*pi
label "$X$" at 2.7,0.1 above
label "$Y$" at 0.1,2.7 right
label "$u$" at 9.7,0.1 above
label "$v$" at 7.1,2.7 right
label "$\Sigma = \mathrm{diag}(1, 4)$" at 0,-3.0 below
label "$A\Sigma A^{T}$" at 7,-3.0 below
