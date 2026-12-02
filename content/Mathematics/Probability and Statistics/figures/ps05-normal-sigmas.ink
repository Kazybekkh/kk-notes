# PS 05: normal densities with mean 0 and sigma = 0.5, 1, 2.
# A wider curve must be lower, since every one has area 1.
size 4.0 2.2
window x -5..5.6 y 0..0.85
axes none
arrow -5,0 to 5.494,0
line -2,-0.01739 to -2,0
label "$-2$" at -2,-0.02782 below
line 2,-0.01739 to 2,0
label "$2$" at 2,-0.02782 below
label "$x$" at 5.494,0.02608 above
curve y = exp(-x^2/(2*0.5^2))/(0.5*sqrt(2*pi)) from -4.8 to 4.8
curve y = exp(-x^2/(2*1^2))/(1*sqrt(2*pi)) from -4.8 to 4.8
curve y = exp(-x^2/(2*2^2))/(2*sqrt(2*pi)) from -4.8 to 4.8
label "$\sigma = 0.5$" at 0.45,0.68 right
label "$\sigma = 1$" at 1.2,0.28 right
label "$\sigma = 2$" at 3.2,0.08
