# PS 11: worked example 11.3 as curves. Prior Beta(8,2) (dashed, mean 0.8), likelihood of
# 5 successes in 10 trials (grey area, normalized, peak at 0.5), posterior Beta(13,7) (solid, mean 0.65).
size 4.0 2.4
window x 0..1.08 y 0..4.2
axes none
arrow 0,0 to 1.0692,0
line 0.5,-0.07875 to 0.5,0
label "$0.5$" at 0.5,-0.126 below
line 0.65,-0.07875 to 0.65,0
label "$0.65$" at 0.65,-0.126 below
line 0.8,-0.07875 to 0.8,0
label "$0.8$" at 0.8,-0.126 below
line 1,-0.07875 to 1,0
label "$1$" at 1,-0.126 below
label "$\theta$" at 1.0692,0.11813 above
curve y = 72*x^7*(1-x)^1 from 0 to 1 dashed
shade under 2772*x^5*(1-x)^5 from 0 to 1
curve y = 352716*x^12*(1-x)^6 from 0 to 1
label "prior" at 0.93,3.4 right
label "likelihood" at 0.27,1.9 left
label "posterior" at 0.6,3.75 left
