# PS 10: worked example 10.5. The 95% interval for the difference in success
# rates, 0.10 +- 0.12 = [-0.02, 0.22], contains 0.
size 3.6 1.0
window x -0.12..0.32 y -0.6..0.7
axes none
arrow -0.1,0 to 0.31,0
line 0,-0.12 to 0,0.2 dashed
line -0.02,0.25 to 0.22,0.25
line -0.02,0.17 to -0.02,0.33
line 0.22,0.17 to 0.22,0.33
point 0.1,0.25
label "$0$" at 0,-0.1 below
label "$-0.02$" at -0.02,0.35
label "$0.22$" at 0.22,0.35
label "$0.10$" at 0.1,0.35
line 0.1,0 to 0.1,-0.05
line 0.2,0 to 0.2,-0.05
label "$0.1$" at 0.1,-0.1 below
label "$0.2$" at 0.2,-0.1 below
