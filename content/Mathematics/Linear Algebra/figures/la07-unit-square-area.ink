# LA 07: the matrix of worked example 7.1, A = [[3,1],[1,2]], sends the unit square (area 1)
# to the parallelogram with sides (3,1) and (1,2), whose area is det A = 6 - 1 = 5.
size 3.2 2.4
window x -0.5..4.6 y -0.5..3.4
aspect equal
ticks x 1 2 3 4
ticks y 1 2 3
polygon 0,0 3,1 4,3 1,2 filled
polygon 0,0 1,0 1,1 0,1 dashed
arrow 0,0 to 3,1
arrow 0,0 to 1,2
label "$Ae_1$" at 3,1 right
label "$Ae_2$" at 0.95,2.05 left
label "area $5$" at 2.0,1.5
label "$1$" at 0.5,0.5
