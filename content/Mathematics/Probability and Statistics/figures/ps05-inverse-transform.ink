# PS 05: inverse transform sampling with F(x) = 1 - e^-x. A uniform u on the
# vertical axis is sent across to the curve and down to x = F^-1(u).
size 3.4 2.1
window x 0..4.3 y 0..1.2
axes none
arrow 0,0 to 4.257,0
arrow 0,0 to 0,1.188
line 1.20397,-0.02571 to 1.20397,0
label "$F^{-1}(u)$" at 1.20397,-0.04114 below
line -0.05691,0.7 to 0,0.7
label "$u$" at -0.09106,0.7 left
line -0.05691,1 to 0,1
label "$1$" at -0.09106,1 left
label "$x$" at 4.257,0.03857 above
label "$F(x)$" at 0.10244,1.188 right
curve y = 1-exp(-x) from 0 to 4.1
line 0,1 to 4.1,1 dashed
arrow 0,0.7 to 1.20397,0.7
arrow 1.20397,0.7 to 1.20397,0.02
point 1.20397,0.7
