# LA 11: worked example 11.5. The camera frame (x_C, y_C) is the world frame (x_W, y_W) turned
# 90 degrees anticlockwise. The object at p_C = (2,0), straight ahead of the camera, is at p_W = (0,2).
size 2.8 2.6
window x -2.0..2.4 y -0.6..2.8
aspect equal
axes none
arrow 0,0 to 1.6,0
arrow 0,0 to 0,1.6
arrow 0,0 to 0,1.1 dashed
arrow 0,0 to -1.1,0 dashed
point 0,2
label "$x_W$" at 1.6,0 right
label "$y_W$" at 0,1.6 right
label "$x_C$" at 0,1.05 left
label "$y_C$" at -1.1,0 above
label "object $p_W=(0,2)$" at 0,2 right
