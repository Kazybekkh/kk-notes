# PS 10: one-sided test at alpha = 0.05. Left curve: the test statistic under H0;
# right (dashed): under an alternative with true effect 3 sd. Beyond the cut-off
# 1.645: shaded under H1 = power (about 0.91); the H0 tail there = alpha; the shaded H1 area left of it = beta.
size 4.4 2.2
window x -3.6..7.0 y 0..0.47
axes none
arrow -3.6,0 to 6.894,0
line 0,-0.00961 to 0,0
label "$0$" at 0,-0.01538 below
line 1.645,-0.00961 to 1.645,0
label "$1.645$" at 1.645,-0.01538 below
line 3,-0.00961 to 3,0
label "$3$" at 3,-0.01538 below
shade under exp(-(x-(3.0))^2/(2*1^2))/(1*sqrt(2*pi)) from 1.645 to 6.6
shade under exp(-(x-(3.0))^2/(2*1^2))/(1*sqrt(2*pi)) from -0.6 to 1.645
shade under exp(-x^2/2)/sqrt(2*pi) from 1.645 to 3.6
curve y = exp(-x^2/2)/sqrt(2*pi) from -3.4 to 3.6
curve y = exp(-(x-(3.0))^2/(2*1^2))/(1*sqrt(2*pi)) from -0.6 to 6.6 dashed
line 1.645,0 to 1.645,0.44
label "$H_0$" at -0.9,0.36 left
label "$H_1$" at 3.5,0.36 right
label "power" at 3.1,0.15
label "$\beta$" at 1.3,0.03
label "$\alpha$" at 1.88,0.024
