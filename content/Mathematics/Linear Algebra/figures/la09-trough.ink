# LA 09: z = x^T S x for positive semidefinite, S = [[1,0],[0,0]]: a trough, flat along the y direction.
size 2.0 2.0
window x -2.0..2.0 y -2.0..2.0 z -0.5..3.2
surface z = x^2 over x -1.3..1.3 y -1.3..1.3 mesh=16
point 0,0,0
