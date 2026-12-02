# LA 06: worked example 6.3. The parabola y = 1 + t^2 passes through all four points
# (-1,2), (0,1), (1,2), (2,5), so the least squares residual is zero.
size 3.0 2.6
window x -1.8..2.6 y -0.5..5.8
axes none
arrow -1.8,0 to 2.556,0
arrow 0,-0.5 to 0,5.737
line -1,-0.10904 to -1,0
label "$-1$" at -1,-0.17446 below
line 1,-0.10904 to 1,0
label "$1$" at 1,-0.17446 below
line 2,-0.10904 to 2,0
label "$2$" at 2,-0.17446 below
line -0.066,2 to 0,2
label "$2$" at -0.1056,2 left
line -0.066,3 to 0,3
label "$3$" at -0.1056,3 left
line -0.066,4 to 0,4
label "$4$" at -0.1056,4 left
line -0.066,5 to 0,5
label "$5$" at -0.1056,5 left
label "$t$" at 2.556,0.16356 above
label "$y$" at 0.1188,5.737 right
curve y = 1+x^2 from -1.6 to 2.15
point -1,2
point 0,1
point 1,2
point 2,5
label "$y=1+t^2$" at 1.3,5.2 left
