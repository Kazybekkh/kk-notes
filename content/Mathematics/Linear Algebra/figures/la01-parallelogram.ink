# LA 01: u = (3,1) and v = (-1,2). Both routes, u then v and v then u (dashed copies),
# end at u + v = (2,3): the diagonal of the parallelogram.
size 3.0 2.6
window x -1.6..3.8 y -0.5..3.6
aspect equal
ticks x -1 1 2 3
ticks y 1 2 3
arrow 0,0 to 3,1
arrow 0,0 to -1,2
arrow 3,1 to 2,3 dashed
arrow -1,2 to 2,3 dashed
arrow 0,0 to 2,3
label "$u$" at 1.6,0.5 below
label "$v$" at -0.5,1.0 left
label "$u+v$" at 1.05,1.65 left
label "$(2,3)$" at 2,3 right
