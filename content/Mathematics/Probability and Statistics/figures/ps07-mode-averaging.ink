# PS 07: half the demonstrations steer left (-1), half right (+1). A single Gaussian
# fitted to them (dashed, mean 0, variance 1.09) peaks at 0: straight ahead.
size 3.8 2.1
window x -2.9..2.9 y 0..0.8
axes none
arrow -2.9,0 to 2.842,0
line -1,-0.01714 to -1,0
label "left" at -1,-0.02743 below
line 0,-0.01714 to 0,0
label "$0$" at 0,-0.02743 below
line 1,-0.01714 to 1,0
label "right" at 1,-0.02743 below
label "steering" at 2.842,0.02571 above
curve y = 0.5*exp(-(x+1)^2/(2*0.09))/(0.3*sqrt(2*pi))+0.5*exp(-(x-1)^2/(2*0.09))/(0.3*sqrt(2*pi)) from -2.7 to 2.7
curve y = exp(-x^2/(2*1.09))/(sqrt(1.09)*sqrt(2*pi)) from -2.7 to 2.7 dashed
label "data" at -1.25,0.68 left
label "Gaussian fit" at 1.45,0.36 right
