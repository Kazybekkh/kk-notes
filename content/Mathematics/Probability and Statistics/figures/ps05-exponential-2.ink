# PS 05: worked example 5.4, Exponential(2). Shaded: P(X > 0.5) = e^-1 = 0.368.
# The median ln2/2 = 0.347 is below the mean 0.5 because of the long right tail.
size 3.4 2.2
window x 0..2.7 y 0..2.3
axes none
arrow 0,0 to 2.673,0
arrow 0,0 to 0,2.277
line 0.347,-0.04705 to 0.347,0
label "$m$" at 0.347,-0.07527 below
line 0.5,-0.04705 to 0.5,0
label "$\mu$" at 0.5,-0.07527 below
line 1,-0.04705 to 1,0
label "$1$" at 1,-0.07527 below
line 2,-0.04705 to 2,0
label "$2$" at 2,-0.07527 below
line -0.03574,1 to 0,1
label "$1$" at -0.05718,1 left
line -0.03574,2 to 0,2
label "$2$" at -0.05718,2 left
label "$x$" at 2.673,0.07057 above
label "$p(x)$" at 0.06432,2.277 right
shade under 2*exp(-2*x) from 0.5 to 2.5
curve y = 2*exp(-2*x) from 0 to 2.5
line 0.347,0 to 0.347,0.99915 dashed
label "$m = 0.347,\ \mu = 0.5$" at 1.2,1.65 right
label "$e^{-1}$" at 1.5,0.55 right
line 1.5,0.55 to 0.9,0.12
label "$p(x) = 2e^{-2x}$" at 0.65,1.1 right
