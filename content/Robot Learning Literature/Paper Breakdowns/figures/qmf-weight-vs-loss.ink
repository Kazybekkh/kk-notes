# QMF Theorem 1: the bound has a Cov(w_m, loss_m) term. A static weight is a constant, so the covariance is 0. A dynamic weight that falls as the loss rises has Cov < 0.
# Schematic scatter, hand drawn, not data.
size 5.5 3.2
window x 0..11 y 0..6.4
axes none
arrow 1.2,1.2 to 10.6,1.2
arrow 1.2,1.2 to 1.2,5.9
label "unimodal loss $\ell^m$ of a sample" at 10.6,0.55 left
label "fusion weight $w^m$" at 1.35,5.8 right
line 1.4,3.4 to 10.2,3.4 dashed
label "static: constant weight, $\mathrm{Cov}=0$" at 1.5,2.3 right
point 1.9,4.81898
point 2.68,4.63671
point 3.46,4.21418
point 4.24,3.99576
point 5.02,3.67126
point 5.8,3.05576
point 6.58,2.69418
point 7.36,2.77093
point 8.14,2.14648
point 8.92,1.79857
point 9.7,1.84382
line 1.7,5.1 to 9.9,1.55
label "dynamic: weight falls as loss rises," at 10.4,5.1 left
label "$\mathrm{Cov}<0$" at 10.4,4.65 left
