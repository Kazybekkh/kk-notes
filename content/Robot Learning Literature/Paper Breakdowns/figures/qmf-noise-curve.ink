# QMF Table 1, NYU Depth V2, average accuracy (%) when 50% of the modalities are corrupted with Gaussian noise of variance eps.
# Late fusion (static): 69.14, 59.63, 51.99 at eps = 0, 5, 10. QMF (dynamic): 70.09, 61.62, 55.60. Gap: 0.95, 1.99, 3.61 points.
size 5.5 3.7
window x 0..11 y 0..7.4
axes none
arrow 1.2,1.4 to 10.6,1.4
arrow 1.2,1.4 to 1.2,6.9
label "noise variance $\epsilon$" at 10.6,0.55 left
label "average accuracy (%), axis starts at 48" at 1.35,7.1 right
line 3,1.3 to 3,1.4
label "$0$" at 3,1.2 below
line 6.5,1.3 to 6.5,1.4
label "$5$" at 6.5,1.2 below
line 10,1.3 to 10,1.4
label "$10$" at 10,1.2 below
line 1.1,1.8 to 1.2,1.8
label "$50$" at 1,1.8 left
line 1.1,3.8 to 1.2,3.8
label "$60$" at 1,3.8 left
line 1.1,5.8 to 1.2,5.8
label "$70$" at 1,5.8 left
line 3,5.628 to 6.5,3.726 dashed
line 6.5,3.726 to 10,2.198 dashed
line 3,5.818 to 6.5,4.124
line 6.5,4.124 to 10,2.92
point 3,5.628 open
point 6.5,3.726 open
point 10,2.198 open
point 3,5.818
point 6.5,4.124
point 10,2.92
label "QMF 55.60" at 10.3,2.92 right
label "late fusion 51.99" at 10.3,2.198 right
label "70.09" at 2.8,5.868 left
label "69.14" at 2.8,5.428 left
label "61.62" at 6.65,4.424
label "59.63" at 6.3,3.526 left
