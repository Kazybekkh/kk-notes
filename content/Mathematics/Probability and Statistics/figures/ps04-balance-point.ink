# PS 04: the bet as weights on a ruler: 0.9 at -1 and 0.1 at 10.
# The ruler balances at E[gain] = 10(0.1) + (-1)(0.9) = 0.1.
size 4.0 2.2
window x -2.2..11.6 y -0.3..1.05
axes none
arrow -2.2,0 to 11.462,0
arrow -1.9,0 to -1.9,1.0365
line -1,-0.02761 to -1,0
label "$-1$" at -1,-0.04418 below
line 0.1,-0.02761 to 0.1,0
label "" at 0.1,-0.04418 below
line 5,-0.02761 to 5,0
label "$5$" at 5,-0.04418 below
line 10,-0.02761 to 10,0
label "$10$" at 10,-0.04418 below
line -2.05525,0.1 to -1.9,0.1
label "$0.1$" at -2.1484,0.1 left
line -2.05525,0.9 to -1.9,0.9
label "$0.9$" at -2.1484,0.9 left
label "gain" at 11.462,0.04142 above
label "$p$" at -1.62055,1.0365 right
polygon -1.25,0 -0.75,0 -0.75,0.9 -1.25,0.9 filled
polygon 9.75,0 10.25,0 10.25,0.1 9.75,0.1 filled
polygon 0.1,0 -0.35,-0.14 0.55,-0.14 filled
label "$\mathbb{E}[\mathrm{gain}] = 0.1$" at 0.1,-0.17 below
