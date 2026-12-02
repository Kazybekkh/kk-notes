# PS 11: worked example 11.4. Prior N(10, 4) (dashed), sensor reading 12 with noise
# variance 1 (grey area), posterior N(11.6, 0.8) (solid): narrower than both.
size 4.0 2.2
window x 4.5..16.5 y 0..0.5
axes none
arrow 4.5,0 to 16.38,0
line 6,-0.01023 to 6,0
label "$6$" at 6,-0.01636 below
line 8,-0.01023 to 8,0
label "$8$" at 8,-0.01636 below
line 10,-0.01023 to 10,0
label "$10$" at 10,-0.01636 below
line 12,-0.01023 to 12,0
label "$12$" at 12,-0.01636 below
line 14,-0.01023 to 14,0
label "$14$" at 14,-0.01636 below
label "metres" at 16.38,0.01534 above
curve y = exp(-(x-10)^2/(2*4))/sqrt(2*pi*4) from 4.7 to 15.3 dashed
shade under exp(-(x-12)^2/(2*1))/sqrt(2*pi*1) from 8.6 to 15.4
curve y = exp(-(x-11.6)^2/(2*0.8))/sqrt(2*pi*0.8) from 8.2 to 15
label "prior" at 7.4,0.15 left
label "sensor" at 13.1,0.36 right
label "posterior" at 11.0,0.46 left
