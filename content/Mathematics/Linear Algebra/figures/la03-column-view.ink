# LA 03: worked example 3.2 in the column view. 4 times column (2,1), then -1 times
# column (0,3) (dashed), lands at (8,1).
size 3.6 2.4
window x -0.6..9.4 y -0.8..5.2
aspect equal
ticks x 2 4 6 8
ticks y 1 2 4
arrow 0,0 to 2,1
arrow 0,0 to 0,3
arrow 0,0 to 8,4 dashed
arrow 8,4 to 8,1 dashed
arrow 0,0 to 8,1
label "$a_1$" at 1.0,0.75 above
label "$a_2$" at 0,2.2 right
label "$4a_1$" at 5,2.5 above
label "$-a_2$" at 8,2.5 right
label "$(8,1)$" at 8,1 below
