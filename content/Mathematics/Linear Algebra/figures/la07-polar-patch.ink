# LA 07: in polar coordinates a small patch with sides dr and d(theta) is close to a rectangle
# with sides dr and r d(theta), so its area is r dr d(theta): the Jacobian determinant is r.
size 3.0 2.6
window x -0.3..3.0 y -0.3..2.6
aspect equal
curve x = 1.8*cos(t), y = 1.8*sin(t) for t 0..1.5708 dashed
curve x = 2.2*cos(t), y = 2.2*sin(t) for t 0..1.5708 dashed
line 0,0 to 2.16506,1.25 dashed
line 0,0 to 1.76777,1.76777 dashed
polygon 1.55885,0.9 1.90526,1.1 1.86824,1.16175 1.82923,1.22225 1.78826,1.28145 1.74538,1.33928 1.70062,1.39567 1.65405,1.45056 1.6057,1.5039 1.55563,1.55563 1.27279,1.27279 1.31376,1.23047 1.35331,1.18682 1.39142,1.14191 1.42804,1.09577 1.46312,1.04846 1.49665,1.00003 1.52856,0.95052 filled
angle at 0,0 from 1,0.57735 to 1,1 "$d\theta$" r=55
label "$dr$" at 1.78205,0.92 below
label "$r\,d\theta$" at 1.79538,1.33928 right
