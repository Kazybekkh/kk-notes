# LA 08: worked example 8.1, A = [[4,1],[2,3]]. The eigenvectors (1,1) and (1,-2) (dashed) are only
# stretched, to (5,5) and (2,-4) (solid), along the dashed lines. By contrast e2 = (0,1) is turned to A e2 = (1,3).
size 3.4 3.4
window x -1.6..6.0 y -4.8..5.8
aspect equal
ticks x 2 4
ticks y -4 -2 2 4
line -1.2,-1.2 to 5.8,5.8 dashed
line -0.6,1.2 to 2.4,-4.8 dashed
arrow 0,0 to 5,5
arrow 0,0 to 2,-4
arrow 0,0 to 1,1
arrow 0,0 to 1,-2
arrow 0,0 to 1,3
label "$(5,5)$" at 5,5 right
label "$(2,-4)$" at 2,-4 right
label "$(1,1)$" at 1.1,0.9 right
label "$(1,-2)$" at 1,-2 right
label "$(1,3)$" at 1,3 above
