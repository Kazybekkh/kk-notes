# PS 09: worked example 9.2 with 7 heads in 10 flips. The likelihood
# L(p) = p^7 (1 - p)^3 (scaled so its peak is 1) is largest at p = 0.7.
size 3.2 2.0
window x 0..1.12 y 0..1.2
axes none
arrow 0,0 to 1.1088,0
arrow 0,0 to 0,1.188
line 0.5,-0.027 to 0.5,0
label "$0.5$" at 0.5,-0.0432 below
line 0.7,-0.027 to 0.7,0
label "$0.7$" at 0.7,-0.0432 below
line 1,-0.027 to 1,0
label "$1$" at 1,-0.0432 below
label "$p$" at 1.1088,0.0405 above
label "$L(p)$" at 0.02835,1.188 right
curve y = x^7*(1-x)^3/0.00222 from 0 to 1
line 0.7,0 to 0.7,1 dashed
point 0.7,1
label "$\hat p = 0.7$" at 0.72,1.02 right
