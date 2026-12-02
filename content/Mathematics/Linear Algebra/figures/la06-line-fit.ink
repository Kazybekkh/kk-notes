# LA 06: worked example 6.1. The least squares line y = 0.833 + 1.5t through (0,1), (1,2), (2,4).
# Dashed: the residuals 0.167, -0.333, 0.167, whose sum of squares (0.167) is as small as possible.
size 3.2 2.6
window x -0.6..2.9 y -0.4..4.8
axes none
arrow -0.6,0 to 2.865,0
arrow 0,-0.4 to 0,4.748
line 1,-0.09 to 1,0
label "$1$" at 1,-0.144 below
line 2,-0.09 to 2,0
label "$2$" at 2,-0.144 below
line -0.04922,1 to 0,1
label "$1$" at -0.07875,1 left
line -0.04922,2 to 0,2
label "$2$" at -0.07875,2 left
line -0.04922,3 to 0,3
label "$3$" at -0.07875,3 left
line -0.04922,4 to 0,4
label "$4$" at -0.07875,4 left
label "$t$" at 2.865,0.135 above
label "$y$" at 0.08859,4.748 right
curve y = 0.83333+1.5*x from -0.4 to 2.6
line 0,1 to 0,0.83333 dashed
point 0,1
line 1,2 to 1,2.33333 dashed
point 1,2
line 2,4 to 2,3.83333 dashed
point 2,4
label "$y=0.833+1.5t$" at 1.6,4.6 left
label "$0.167$" at 0.1,0.55 right
label "$-0.333$" at 1.05,2.17 right
label "$0.167$" at 2.05,3.92 right
