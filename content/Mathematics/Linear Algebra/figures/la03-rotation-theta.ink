# LA 03: rotation by theta (here 30 degrees). e1 lands at (cos theta, sin theta) and e2 at
# (-sin theta, cos theta); these are the columns of R_theta.
size 2.8 2.8
window x -1.4..1.6 y -0.4..1.5
aspect equal
curve x = cos(t), y = sin(t) for t 0..2.12 dashed
arrow 0,0 to 1,0
arrow 0,0 to 0,1
arrow 0,0 to 0.86603,0.5
arrow 0,0 to -0.5,0.86603
angle at 0,0 from 1,0 to 0.86603,0.5 "$\theta$"
angle at 0,0 from 0,1 to -0.5,0.86603 "$\theta$"
label "$e_1$" at 1,0 below
label "$e_2$" at 0.05,1.1 right
label "$(\cos\theta,\sin\theta)$" at 0.86603,0.5 right
label "$(-\sin\theta,\cos\theta)$" at -0.5,0.86603 left
