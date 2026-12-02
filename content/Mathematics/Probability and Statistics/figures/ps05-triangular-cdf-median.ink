# PS 05: worked example 5.2, CDF F(x) = x^2/4 on [0, 2]. F = 1/2 at the median
# sqrt(2) = 1.41, a little above the mean 4/3.
size 2.8 2.2
window x 0..2.6 y 0..1.2
axes none
arrow 0,0 to 2.574,0
arrow 0,0 to 0,1.188
line 1.41421,-0.02455 to 1.41421,0
label "$\sqrt{2}$" at 1.41421,-0.03927 below
line 2,-0.02455 to 2,0
label "$2$" at 2,-0.03927 below
line -0.04179,0.5 to 0,0.5
label "$\frac{1}{2}$" at -0.06686,0.5 left
line -0.04179,1 to 0,1
label "$1$" at -0.06686,1 left
label "$x$" at 2.574,0.03682 above
label "$F(x)$" at 0.07521,1.188 right
curve y = x^2/4 from 0 to 2
line 2,1 to 2.45,1
line 0,0.5 to 1.41421,0.5 dashed
line 1.41421,0 to 1.41421,0.5 dashed
point 1.41421,0.5
