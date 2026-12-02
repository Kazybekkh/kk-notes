# PS 03: Binomial(5, 0.8). The shaded bars, k <= 3, total about 0.26:
# a good policy often looks mediocre in 5 trials.
size 3.4 2.2
window x -0.9..5.9 y 0..0.5
axes none
arrow -0.9,0 to 5.832,0
arrow -0.7,0 to -0.7,0.495
line 0,-0.01023 to 0,0
label "$0$" at 0,-0.01636 below
line 1,-0.01023 to 1,0
label "$1$" at 1,-0.01636 below
line 2,-0.01023 to 2,0
label "$2$" at 2,-0.01636 below
line 3,-0.01023 to 3,0
label "$3$" at 3,-0.01636 below
line 4,-0.01023 to 4,0
label "$4$" at 4,-0.01636 below
line 5,-0.01023 to 5,0
label "$5$" at 5,-0.01636 below
line -0.79,0.2 to -0.7,0.2
label "$0.2$" at -0.844,0.2 left
line -0.79,0.4 to -0.7,0.4
label "$0.4$" at -0.844,0.4 left
label "$k$" at 5.832,0.01534 above
label "$P(X=k)$" at -0.538,0.495 right
polygon -0.3,0 0.3,0 0.3,0.00032 -0.3,0.00032 filled
polygon 0.7,0 1.3,0 1.3,0.0064 0.7,0.0064 filled
polygon 1.7,0 2.3,0 2.3,0.0512 1.7,0.0512 filled
polygon 2.7,0 3.3,0 3.3,0.2048 2.7,0.2048 filled
polygon 3.7,0 4.3,0 4.3,0.4096 3.7,0.4096
polygon 4.7,0 5.3,0 5.3,0.32768 4.7,0.32768
label "$0.2048$" at 3,0.2098
label "$0.4096$" at 4,0.4146
label "$0.3277$" at 5,0.33268
