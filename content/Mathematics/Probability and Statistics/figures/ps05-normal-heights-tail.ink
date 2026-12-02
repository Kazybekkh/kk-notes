# PS 05: worked example 5.5, heights ~ N(170, 10^2). Shaded: P(height > 185),
# z = 1.5, area 1 - 0.933 = 0.067.
size 4.0 2.0
window x 132..212 y 0..0.046
axes none
arrow 132,0 to 211.2,0
line 150,-0.00103 to 150,0
label "$150$" at 150,-0.00166 below
line 170,-0.00103 to 170,0
label "$170$" at 170,-0.00166 below
line 185,-0.00103 to 185,0
label "$185$" at 185,-0.00166 below
line 200,-0.00103 to 200,0
label "$200$" at 200,-0.00166 below
label "cm" at 211.2,0.00155 above
shade under exp(-(x-170)^2/200)/(10*sqrt(2*pi)) from 185 to 208
curve y = exp(-(x-170)^2/200)/(10*sqrt(2*pi)) from 134 to 208
line 185,0 to 185,0.01295
label "$0.067$" at 192,0.012 right
line 192.5,0.011 to 188,0.004
