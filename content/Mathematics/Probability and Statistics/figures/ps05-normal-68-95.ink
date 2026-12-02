# PS 05: standard normal. About 68% of the area lies within 1 sd of the mean
# (darker), about 95% within 2 sd.
size 4.2 2.2
window x -3.9..3.9 y 0..0.48
axes none
arrow -3.9,0 to 3.822,0
line -2,-0.00982 to -2,0
label "$\mu-2\sigma$" at -2,-0.01571 below
line -1,-0.00982 to -1,0
label "$\mu-\sigma$" at -1,-0.01571 below
line 0,-0.00982 to 0,0
label "$\mu$" at 0,-0.01571 below
line 1,-0.00982 to 1,0
label "$\mu+\sigma$" at 1,-0.01571 below
line 2,-0.00982 to 2,0
label "$\mu+2\sigma$" at 2,-0.01571 below
label "$x$" at 3.822,0.01473 above
shade under exp(-x^2/2)/sqrt(2*pi) from -2 to 2
shade under exp(-x^2/2)/sqrt(2*pi) from -1 to 1
curve y = exp(-x^2/2)/sqrt(2*pi) from -3.7 to 3.7
label "$68\%$" at 0,0.1
label "$95\%$" at 2.4,0.27 right
line 2.45,0.27 to 1.5,0.05
