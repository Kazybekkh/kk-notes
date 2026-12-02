# PS 03: Bernoulli variance p(1 - p): largest (1/4) at p = 1/2, zero at p = 0 and 1
size 2.8 1.9
window x 0..1.18 y 0..0.32
axes none
arrow 0,0 to 1.1682,0
arrow 0,0 to 0,0.3168
line 0.5,-0.00758 to 0.5,0
label "$\frac{1}{2}$" at 0.5,-0.01213 below
line 1,-0.00758 to 1,0
label "$1$" at 1,-0.01213 below
line -0.01896,0.25 to 0,0.25
label "$\frac{1}{4}$" at -0.03034,0.25 left
label "$p$" at 1.1682,0.01137 above
label "$p(1-p)$" at 0.03414,0.3168 right
curve y = x*(1-x) from 0 to 1
line 0.5,0 to 0.5,0.25 dashed
line 0,0.25 to 0.5,0.25 dashed
