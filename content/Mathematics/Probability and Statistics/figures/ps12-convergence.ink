# PS 12: P(sunny) on day t, starting sunny (dots) or rainy (open dots). Both approach
# the stationary value 5/6 (dashed); the gap shrinks by the factor 0.4 every step.
size 4.0 2.4
window x -0.6..8.9 y -0.12..1.12
axes none
arrow -0.6,0 to 8.805,0
line 0,-0.02325 to 0,0
label "$0$" at 0,-0.0372 below
line 1,-0.02325 to 1,0
label "$1$" at 1,-0.0372 below
line 2,-0.02325 to 2,0
label "$2$" at 2,-0.0372 below
line 3,-0.02325 to 3,0
label "$3$" at 3,-0.0372 below
line 4,-0.02325 to 4,0
label "$4$" at 4,-0.0372 below
line 5,-0.02325 to 5,0
label "$5$" at 5,-0.0372 below
line 6,-0.02325 to 6,0
label "$6$" at 6,-0.0372 below
line 7,-0.02325 to 7,0
label "$7$" at 7,-0.0372 below
line 8,-0.02325 to 8,0
label "$8$" at 8,-0.0372 below
line -0.10687,0.5 to 0,0.5
label "$0.5$" at -0.171,0.5 left
line -0.10687,0.83333 to 0,0.83333
label "$5/6$" at -0.171,0.83333 left
line -0.10687,1 to 0,1
label "$1$" at -0.171,1 left
label "$t$" at 8.805,0.03488 above
line 0,0.83333 to 8.5,0.83333 dashed
line 0,0 to 1,0.5
line 1,0.5 to 2,0.7
line 2,0.7 to 3,0.78
line 3,0.78 to 4,0.812
line 4,0.812 to 5,0.8248
line 5,0.8248 to 6,0.82992
line 6,0.82992 to 7,0.83197
line 7,0.83197 to 8,0.83279
point 0,0 open
point 1,0.5 open
point 2,0.7 open
point 3,0.78 open
point 4,0.812 open
point 5,0.8248 open
point 6,0.82992 open
point 7,0.83197 open
point 8,0.83279 open
line 0,1 to 1,0.9
line 1,0.9 to 2,0.86
line 2,0.86 to 3,0.844
line 3,0.844 to 4,0.8376
line 4,0.8376 to 5,0.83504
line 5,0.83504 to 6,0.83402
line 6,0.83402 to 7,0.83361
line 7,0.83361 to 8,0.83344
point 0,1
point 1,0.9
point 2,0.86
point 3,0.844
point 4,0.8376
point 5,0.83504
point 6,0.83402
point 7,0.83361
point 8,0.83344
label "start sunny" at 0.3,1.0 right
label "start rainy" at 1.15,0.3 right
