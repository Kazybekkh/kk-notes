# PS 11: the four priors in the table: Beta(1,1) flat, Beta(2,2) gentle hump,
# Beta(8,2) peaked near 0.8, Beta(50,50) a sharp spike at 0.5.
size 4.0 2.6
window x 0..1.22 y 0..8.8
axes none
arrow 0,0 to 1.2078,0
line 0.5,-0.15231 to 0.5,0
label "$0.5$" at 0.5,-0.24369 below
line 1,-0.15231 to 1,0
label "$1$" at 1,-0.24369 below
line -0.01372,2 to 0,2
label "$2$" at -0.02196,2 left
line -0.01372,4 to 0,4
label "$4$" at -0.02196,4 left
line -0.01372,6 to 0,6
label "$6$" at -0.02196,6 left
line -0.01372,8 to 0,8
label "$8$" at -0.02196,8 left
label "$\theta$" at 1.2078,0.22846 above
line 0,1 to 1,1
curve y = 6*x^1*(1-x)^1 from 0 to 1
curve y = 72*x^7*(1-x)^1 from 0 to 1
curve y = 2.52228e+30*x^49*(1-x)^49 from 0 to 1
label "$(1,1)$" at 1.01,1.0 right
label "$(2,2)$" at 0.27,1.45 above
label "$(8,2)$" at 0.86,3.9 right
label "$(50,50)$" at 0.53,8.1 right
