# PS 01: the 36 equally likely outcomes (i, j) of two dice. The six filled
# points have sum 7 and lie on one diagonal, so P(sum = 7) = 6/36 = 1/6.
size 2.9 2.9
window x 0..7.2 y 0..7.2
aspect equal
axes none
arrow 0,0 to 7.128,0
arrow 0,0 to 0,7.128
line 1,-0.11172 to 1,0
label "$1$" at 1,-0.17876 below
line 2,-0.11172 to 2,0
label "$2$" at 2,-0.17876 below
line 3,-0.11172 to 3,0
label "$3$" at 3,-0.17876 below
line 4,-0.11172 to 4,0
label "$4$" at 4,-0.17876 below
line 5,-0.11172 to 5,0
label "$5$" at 5,-0.17876 below
line 6,-0.11172 to 6,0
label "$6$" at 6,-0.17876 below
line -0.11172,1 to 0,1
label "$1$" at -0.17876,1 left
line -0.11172,2 to 0,2
label "$2$" at -0.17876,2 left
line -0.11172,3 to 0,3
label "$3$" at -0.17876,3 left
line -0.11172,4 to 0,4
label "$4$" at -0.17876,4 left
line -0.11172,5 to 0,5
label "$5$" at -0.17876,5 left
line -0.11172,6 to 0,6
label "$6$" at -0.17876,6 left
label "$i$" at 7.128,0.16759 above
label "$j$" at 0.2011,7.128 right
point 1,1 open
point 1,2 open
point 1,3 open
point 1,4 open
point 1,5 open
point 1,6
point 2,1 open
point 2,2 open
point 2,3 open
point 2,4 open
point 2,5
point 2,6 open
point 3,1 open
point 3,2 open
point 3,3 open
point 3,4
point 3,5 open
point 3,6 open
point 4,1 open
point 4,2 open
point 4,3
point 4,4 open
point 4,5 open
point 4,6 open
point 5,1 open
point 5,2
point 5,3 open
point 5,4 open
point 5,5 open
point 5,6 open
point 6,1
point 6,2 open
point 6,3 open
point 6,4 open
point 6,5 open
point 6,6 open
line 0.6,6.4 to 6.4,0.6 dashed
label "$i + j = 7$" at 4.3,3.3 right
