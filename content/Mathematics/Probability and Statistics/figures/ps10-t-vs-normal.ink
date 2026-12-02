# PS 10: the t distribution with 4 degrees of freedom (n = 5, dashed) against the
# standard normal: same centre, heavier tails, so the 95% cut-off moves from 1.96 to 2.776.
size 4.0 2.0
window x -4.6..4.9 y 0..0.47
axes none
arrow -4.6,0 to 4.805,0
line -2.776,-0.01057 to -2.776,0
label "$-2.776$" at -2.776,-0.01692 below
line 0,-0.01057 to 0,0
label "$0$" at 0,-0.01692 below
line 2.776,-0.01057 to 2.776,0
label "$2.776$" at 2.776,-0.01692 below
curve y = exp(-x^2/2)/sqrt(2*pi) from -4.4 to 4.4
curve y = 0.375*(1+x^2/4)^(-2.5) from -4.4 to 4.4 dashed
label "normal" at -0.35,0.41 left
label "$t_4$" at 1.15,0.25 right
