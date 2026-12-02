# PS 06: worked example 6.5. One-sd ellipse of a position estimate with sd 0.2 m
# in x and 0.1 m in y, and the direction d = (0.6, 0.8). Along d the sd is 0.144 m.
size 2.8 2.2
axes none
aspect equal
arrow -0.32,0 to 0.34,0
arrow 0,-0.24 to 0,0.28
curve x = 0+0.2*cos(t)-(0)*sin(t), y = 0+0*cos(t)+0.1*sin(t) for t 0..2*pi
arrow 0,0 to 0.18,0.24
line -0.144*0.6,-0.144*0.8 to 0.144*0.6,0.144*0.8 dashed
label "$d$" at 0.18,0.24 right
label "$0.2$" at 0.26,-0.01 below
label "$0.1$" at 0.012,-0.125 right
label "$x$" at 0.34,0.01 above
label "$y$" at 0.01,0.28 right
