# PS 10: 95% of the standard normal lies within +-1.96, leaving 2.5% in each tail.
size 4.0 2.0
window x -3.9..3.9 y 0..0.48
axes none
arrow -3.9,0 to 3.822,0
line -1.96,-0.0108 to -1.96,0
label "$-1.96$" at -1.96,-0.01728 below
line 0,-0.0108 to 0,0
label "$0$" at 0,-0.01728 below
line 1.96,-0.0108 to 1.96,0
label "$1.96$" at 1.96,-0.01728 below
label "$z$" at 3.822,0.0162 above
shade under exp(-x^2/2)/sqrt(2*pi) from -1.96 to 1.96
curve y = exp(-x^2/2)/sqrt(2*pi) from -3.7 to 3.7
line -1.96,0 to -1.96,0.05844
line 1.96,0 to 1.96,0.05844
label "$95\%$" at 0,0.12
label "$2.5\%$" at -2.6,0.1
label "$2.5\%$" at 2.6,0.1
line -2.6,0.095 to -2.25,0.02
line 2.6,0.095 to 2.25,0.02
