# PS 11: worked examples 11.1 and 11.2 with a flat prior. After 3 of 3: Beta(4,1), shaded
# 95% credible interval [0.40, 0.99]. After 30 of 40: Beta(31,11), mean 0.738, sd 0.067.
size 4.0 2.4
window x 0..1.3 y 0..6.6
axes none
arrow 0,0 to 1.287,0
line 0.4,-0.12375 to 0.4,0
label "$0.4$" at 0.4,-0.198 below
line 0.738,-0.12375 to 0.738,0
label "$0.738$" at 0.738,-0.198 below
line 1,-0.12375 to 1,0
label "$1$" at 1,-0.198 below
line -0.01462,2 to 0,2
label "$2$" at -0.0234,2 left
line -0.01462,4 to 0,4
label "$4$" at -0.0234,4 left
line -0.01462,6 to 0,6
label "$6$" at -0.0234,6 left
label "$\theta$" at 1.287,0.18562 above
shade under 4*x^3*(1-x)^0 from 0.398 to 0.994
curve y = 4*x^3*(1-x)^0 from 0 to 1
curve y = 3.47541e+10*x^30*(1-x)^10 from 0.3 to 1 dashed
label "Beta$(4,1)$" at 1.01,4.0 right
label "Beta$(31,11)$" at 0.79,5.9 right
