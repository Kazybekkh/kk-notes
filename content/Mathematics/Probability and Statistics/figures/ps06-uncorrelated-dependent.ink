# PS 06: X uniform on {-1, 0, 1} and Y = X^2. Y is a function of X, yet
# Cov(X, Y) = 0: the points have no straight-line trend.
size 2.6 1.7
window x -1.7..1.9 y -0.35..1.5
aspect equal
axes none
arrow -1.7,0 to 1.864,0
arrow 0,-0.2 to 0,1.4815
line -1,-0.04897 to -1,0
label "$-1$" at -1,-0.07835 below
line 1,-0.04897 to 1,0
label "$1$" at 1,-0.07835 below
line -0.06231,1 to 0,1
label "$1$" at -0.09969,1 left
label "$x$" at 1.864,0.07346 above
label "$y$" at 0.11215,1.4815 right
curve y = x^2 from -1.2 to 1.2 dashed
point -1,1
point 0,0
point 1,1
