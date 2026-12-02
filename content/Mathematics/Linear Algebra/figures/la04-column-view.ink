# LA 04: column view of the same system. 1 times (1,3) plus 2 times (2,4) (dashed) builds (5,11).
size 2.4 3.4
window x -1.8..6.6 y -0.8..11.8
aspect equal
axes none
point 0,0
arrow 0,0 to 1,3
arrow 0,0 to 2,4
arrow 1,3 to 3,7 dashed
arrow 3,7 to 5,11 dashed
arrow 0,0 to 5,11
label "$(1,3)$" at 1,3 left
label "$(2,4)$" at 2,4 right
label "$(5,11)$" at 5,11 right
