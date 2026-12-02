# LA 08: worked example 8.3. Directions of x, Ax, A^2 x, A^3 x, A^4 x for x = (2,-1) (each scaled to
# length 1). The 5^k component along v1 = (1,1) (dashed line) takes over, so the directions line up with it.
size 2.8 2.6
window x -0.3..1.5 y -0.7..1.1
aspect equal
axes none
line -0.2,-0.2 to 1.0,1.0 dashed
curve x = cos(t), y = sin(t) for t -0.6..1.0 dashed
point 0,0
arrow 0,0 to 0.89443,-0.44721
label "$x$" at 0.89443,-0.44721 right
arrow 0,0 to 0.98995,0.14142
label "$Ax$" at 0.98995,0.14142 right
arrow 0,0 to 0.8627,0.50572
label "$A^2x$" at 0.8627,0.50572 right
arrow 0,0 to 0.77344,0.63387
arrow 0,0 to 0.73406,0.67909
label "$v_1$" at 1.0,1.0 right
