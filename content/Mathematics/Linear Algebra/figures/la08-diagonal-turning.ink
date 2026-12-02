# LA 08: A = [[2,0],[0,3]] applied to (1,0), (0,1) and (1,1) (dashed inputs, solid outputs).
# (2,0) and (0,3) keep their directions; (1,1) is turned to (2,3), which points more steeply.
size 2.8 2.8
window x -0.5..3.4 y -0.5..3.6
aspect equal
arrow 0,0 to 2,0
arrow 0,0 to 0,3
arrow 0,0 to 2,3
arrow 0,0 to 1,0 dashed
arrow 0,0 to 0,1 dashed
arrow 0,0 to 1,1 dashed
label "$(1,1)$" at 1,1 right
label "$(2,3)$" at 2,3 right
label "$(2,0)$" at 2,0.05 above
label "$(0,3)$" at 0.05,3 right
