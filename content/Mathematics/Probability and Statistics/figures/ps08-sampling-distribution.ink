# PS 08: sampling distribution of the mean (normal data, mu = 0, sigma = 1) for
# n = 1, 4, 16: centred on mu, with sd sigma/sqrt(n) = 1, 1/2, 1/4.
size 3.8 2.2
window x -3.6..3.9 y 0..1.75
axes none
arrow -3.6,0 to 3.825,0
line 0,-0.0358 to 0,0
label "$\mu$" at 0,-0.05727 below
label "$\bar x$" at 3.825,0.05369 above
curve y = exp(-(x-(0))^2/(2*1^2))/(1*sqrt(2*pi)) from -3.4 to 3.4
curve y = exp(-(x-(0))^2/(2*0.5^2))/(0.5*sqrt(2*pi)) from -3.4 to 3.4
curve y = exp(-(x-(0))^2/(2*0.25^2))/(0.25*sqrt(2*pi)) from -3.4 to 3.4
label "$n = 16$" at 0.35,1.5 right
label "$n = 4$" at 0.75,0.6 right
label "$n = 1$" at 1.75,0.18 right
