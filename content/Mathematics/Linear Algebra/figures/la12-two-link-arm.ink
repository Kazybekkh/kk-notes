# LA 12: the two-link arm of worked example 12.4 (l1 = 1.2, l2 = 0.9, q1 = 30 degrees, q2 = 60 degrees).
# q2 is measured from the line of the first link. Dashed: a straight-arm pose (q2 = 0), a singularity
# where det J = l1 l2 sin q2 = 0 and the hand cannot move along the arm.
size 3.2 3.0
window x -0.4..2.6 y -0.8..2.0
aspect equal
axes none
line -0.3,0 to 2.3,0
line 0,0 to 1.03923,0.6
line 1.03923,0.6 to 1.03923,1.5
line 1.03923,0.6 to 1.55885,0.9 dashed
line 0,0 to 2.02844,-0.54352 dashed
point 0,0
point 1.03923,0.6
point 1.03923,1.5
angle at 0,0 from 1,0 to 1.03923,0.6 "$q_1$" r=34
angle at 1.03923,0.6 from 1.90526,1.1 to 1.03923,1.5 "$q_2$" r=18
label "$l_1$" at 0.51962,0.35 above
label "$l_2$" at 0.98923,1.05 left
label "hand" at 1.03923,1.5 right
label "$q_2=0$" at 2.02844,-0.54352 right
