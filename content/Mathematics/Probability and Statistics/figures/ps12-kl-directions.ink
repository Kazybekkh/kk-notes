# PS 12: data p with two modes (grey). Minimizing KL(p||q) over Gaussians q gives the wide
# cover N(0, 4.36) (solid), peak in the empty middle. Minimizing KL(q||p) locks onto one
# mode, here approximately N(2, 0.36) (dashed).
size 4.2 2.4
window x -5.5..6.2 y 0..0.72
axes none
arrow -5.5,0 to 6.083,0
line -2,-0.0135 to -2,0
label "$-2$" at -2,-0.0216 below
line 0,-0.0135 to 0,0
label "$0$" at 0,-0.0216 below
line 2,-0.0135 to 2,0
label "$2$" at 2,-0.0216 below
shade under 0.5*exp(-(x+2)^2/0.72)/(0.6*sqrt(2*pi))+0.5*exp(-(x-2)^2/0.72)/(0.6*sqrt(2*pi)) from -4.5 to 4.5
curve y = exp(-x^2/8.72)/(2.08806*sqrt(2*pi)) from -5.3 to 5.3
curve y = exp(-(x-2)^2/0.72)/(0.6*sqrt(2*pi)) from 0.2 to 3.8 dashed
label "$\mathrm{KL}(p\,\|\,q)$" at -3.2,0.3 left
line -3.3,0.28 to -2.6,0.095
label "$\mathrm{KL}(q\,\|\,p)$" at 2.6,0.62 right
label "$p$" at -2,0.36 above
