# PS 10: worked example 10.4. Under H0 the number of heads is about N(50, 5^2).
# The shaded tails (<= 40 and >= 60) have total area about 0.046: the two-sided p-value.
size 4.0 2.0
window x 31..71 y 0..0.092
axes none
arrow 31,0 to 70.6,0
line 40,-0.00207 to 40,0
label "$40$" at 40,-0.00331 below
line 50,-0.00207 to 50,0
label "$50$" at 50,-0.00331 below
line 60,-0.00207 to 60,0
label "$60$" at 60,-0.00331 below
label "heads" at 70.6,0.0031 above
shade under exp(-(x-(50))^2/(2*5^2))/(5*sqrt(2*pi)) from 33 to 40
shade under exp(-(x-(50))^2/(2*5^2))/(5*sqrt(2*pi)) from 60 to 67
curve y = exp(-(x-(50))^2/(2*5^2))/(5*sqrt(2*pi)) from 33 to 67
label "$0.023$" at 64,0.03 right
line 64.5,0.029 to 62,0.006
label "$0.023$" at 36,0.03 left
line 35.5,0.029 to 38,0.006
label "observed" at 60,0.075
arrow 60,0.073 to 60,0.054
