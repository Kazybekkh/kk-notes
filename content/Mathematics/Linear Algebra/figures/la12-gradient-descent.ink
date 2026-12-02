# LA 12: worked example 12.7, gradient descent on L = (x^2 + 5y^2)/2 from (-4, 1.5), 12 steps each.
# Solid, eta = 0.37: the y error is multiplied by -0.85 per step, so it bounces across the valley.
# Dashed, eta = 0.08: smooth but slow, x shrinks by only 0.92 per step. Ellipses: level curves.
size 4.6 2.0
window x -4.7..4.7 y -2.0..2.0
aspect equal
axes none
point 0,0
curve x = 1*cos(t), y = 0.44721*sin(t) for t 0..2*pi
curve x = 2*cos(t), y = 0.89443*sin(t) for t 0..2*pi
curve x = 3*cos(t), y = 1.34164*sin(t) for t 0..2*pi
curve x = 4*cos(t), y = 1.78885*sin(t) for t 0..2*pi
line -4,1.5 to -2.52,-1.275
line -2.52,-1.275 to -1.5876,1.08375
line -1.5876,1.08375 to -1.00019,-0.92119
line -1.00019,-0.92119 to -0.63012,0.78301
line -0.63012,0.78301 to -0.39697,-0.66556
line -0.39697,-0.66556 to -0.25009,0.56572
line -0.25009,0.56572 to -0.15756,-0.48087
line -0.15756,-0.48087 to -0.09926,0.40874
line -0.09926,0.40874 to -0.06254,-0.34743
line -0.06254,-0.34743 to -0.0394,0.29531
line -0.0394,0.29531 to -0.02482,-0.25101
line -0.02482,-0.25101 to -0.01564,0.21336
point -4,1.5
point -2.52,-1.275
point -1.5876,1.08375
point -1.00019,-0.92119
point -0.63012,0.78301
point -0.39697,-0.66556
point -0.25009,0.56572
point -0.15756,-0.48087
point -0.09926,0.40874
point -0.06254,-0.34743
point -0.0394,0.29531
point -0.02482,-0.25101
point -0.01564,0.21336
line -4,1.5 to -3.68,0.9 dashed
line -3.68,0.9 to -3.3856,0.54 dashed
line -3.3856,0.54 to -3.11475,0.324 dashed
line -3.11475,0.324 to -2.86557,0.1944 dashed
line -2.86557,0.1944 to -2.63633,0.11664 dashed
line -2.63633,0.11664 to -2.42542,0.06998 dashed
line -2.42542,0.06998 to -2.23139,0.04199 dashed
line -2.23139,0.04199 to -2.05288,0.02519 dashed
line -2.05288,0.02519 to -1.88865,0.01512 dashed
line -1.88865,0.01512 to -1.73755,0.00907 dashed
line -1.73755,0.00907 to -1.59855,0.00544 dashed
line -1.59855,0.00544 to -1.47067,0.00327 dashed
point -3.68,0.9 open
point -3.3856,0.54 open
point -3.11475,0.324 open
point -2.86557,0.1944 open
point -2.63633,0.11664 open
point -2.42542,0.06998 open
point -2.23139,0.04199 open
point -2.05288,0.02519 open
point -1.88865,0.01512 open
point -1.73755,0.00907 open
point -1.59855,0.00544 open
point -1.47067,0.00327 open
label "$\eta=0.37$" at -3.1,-1.35 below
label "$\eta=0.08$" at -3.4,1.45 above
