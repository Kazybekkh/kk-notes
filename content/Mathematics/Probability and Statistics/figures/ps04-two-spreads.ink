# PS 04: {4, 6} and {0, 10}, each equally likely, both have mean 5;
# the second is far more spread out (sd 1 versus 5).
size 4.0 1.5
window x -1..13.2 y -0.7..1.6
axes none
line -0.5,0 to 10.8,0
line -0.5,1 to 10.8,1
point 4,1
point 6,1
point 0,0
point 10,0
line 5,-0.35 to 5,1.35 dashed
label "$\mu = 5$" at 5,1.35
label "$4$" at 4,1.1
label "$6$" at 6,1.1
label "$0$" at 0,0.1
label "$10$" at 10,0.1
label "$\sigma = 1$" at 11.0,1 right
label "$\sigma = 5$" at 11.0,0 right
