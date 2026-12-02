# LA 06: one Gram-Schmidt step in 2-D with a1 = (3,1), a2 = (1,2). Remove from a2 its projection
# (1.5,0.5) onto a1; what is left, u2 = (-0.5,1.5), is perpendicular to a1.
size 3.0 2.2
window x -1.0..3.6 y -0.4..2.4
aspect equal
axes none
point 0,0
line -0.6,-0.2 to 3.5,1.1667 dashed
arrow 0,0 to 3,1
arrow 0,0 to 1,2
arrow 0,0 to 1.5,0.5
line 1.5,0.5 to 1,2 dashed
arrow 0,0 to -0.5,1.5
angle at 0,0 from 3,1 to -0.5,1.5 right
label "$a_1$" at 3,1 right
label "$a_2$" at 1,2 right
label "proj" at 1.5,0.5 below
label "$u_2$" at -0.5,1.5 left
