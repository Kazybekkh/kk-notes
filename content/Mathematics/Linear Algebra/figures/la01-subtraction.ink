# LA 01: u - v is the arrow from the tip of v to the tip of u.
# With u = (5,4) and v = (2,1): u - v = (3,3).
size 2.8 2.4
window x -0.5..5.8 y -0.5..4.8
aspect equal
ticks x 1 2 3 4 5
ticks y 1 2 3 4
arrow 0,0 to 5,4
arrow 0,0 to 2,1
arrow 2,1 to 5,4 dashed
label "$u$" at 2.3,1.95 left
label "$v$" at 1.2,0.55 below
label "$u-v$" at 3.6,2.5 right
